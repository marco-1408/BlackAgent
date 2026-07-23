#!/usr/bin/env bash
###############################################################################
#
#  build_context.sh  -  BlackAgent Project Context Builder
#
#  Generates the best possible single-document representation of the BlackAgent
#  project for consumption by Large Language Models (Claude, GPT, Gemini, ...).
#
#  This is NOT a documentation concatenator. It is a two-phase compiler:
#
#      PHASE 1  COLLECT   Walk the project once and build an in-memory model
#                         (file inventory + per-section grouping + diagram
#                         correlation + counts + git/version metadata).
#
#      PHASE 2  RENDER    Serialise that model into an output format.
#                         Markdown is the default; a JSON exporter is included
#                         to demonstrate that new formats are just new
#                         renderers over the same model (YAML, etc. slot in
#                         the same way -- see render_yaml stub).
#
#  Because collection and rendering are decoupled, future features listed in
#  the project roadmap (JSON/YAML export, version numbers, git commit hash,
#  incremental generation, richer statistics) are localized additions, not
#  rewrites.
#
#  ---------------------------------------------------------------------------
#  USAGE
#      ./build_context.sh [OPTIONS] [PROJECT_ROOT]
#
#      PROJECT_ROOT              Project root folder. Default: current directory.
#
#  OPTIONS
#      -o, --output FILE         Output path.
#                                Default: <PROJECT_ROOT>/BlackAgent_Context.md
#      -f, --format FORMAT       Output format: md (default) | json
#          --json-sidecar        Also write a JSON metadata sidecar next to the
#                                Markdown output (only meaningful with -f md).
#      -h, --help                Show this help and exit.
#
#  OUTPUT is written atomically (built in a temp file, then renamed) so a failed
#  run never leaves a corrupted or half-written document behind.
#
#  PORTABILITY: pure Bash 4.4+ and common GNU coreutils (find, sort, basename,
#  dirname, date, cat, printf, mktemp, tr, wc, head). `git` is optional and used
#  only if present. Tested on Arch Linux.
#
###############################################################################

# --- Strict mode -------------------------------------------------------------
#   -e            exit on any unhandled error
#   -u            error on use of an unset variable
#   -o pipefail   a pipeline fails if ANY stage fails, not just the last one
set -euo pipefail

# Version of THIS builder tool (distinct from the project's own version).
readonly SCRIPT_VERSION="2.0.0"


###############################################################################
# CONFIGURATION  (everything tunable lives here)
###############################################################################

# Base name of the generated document.
readonly DEFAULT_OUTPUT_NAME="BlackAgent_Context.md"

# Human-facing project name, shown in banners. Auto-derived from the root
# folder name if left empty.
PROJECT_LABEL=""

# Directories pruned completely (exact-name match, any depth). Hidden dirs
# (names starting with a dot) are pruned automatically, so .git / .obsidian
# do not need listing here.
IGNORE_DIRS=(
    "__pycache__"
    "node_modules"
)

# File-name globs to ignore (matched against basename). Hidden files (dot
# prefix, e.g. .gitignore) are ignored automatically.
IGNORE_FILE_GLOBS=(
    "*~"        # editor backup files
    "*.bak"     # generic backups
    "*.old"     # generic backups
    "*.orig"    # merge-conflict leftovers
    "*.swp"     # vim swap files
    "*.swo"     # vim swap files
    "*.tmp"     # temporary files
    "*.temp"    # temporary files
    "#*#"       # emacs auto-save files
    "*.zip"     # zip archives
)

# Lower-case extensions (no dot) treated as images  -> referenced by path only.
IMAGE_EXTS=("png" "jpg" "jpeg")

# Lower-case extensions (no dot) whose FULL content is embedded.
# Add "txt", "py", "json", ... here to embed more file types verbatim.
FULLTEXT_EXTS=("md" "markdown")

# A top-level directory whose name matches this glob is rendered as the special
# DIAGRAMS section (drawio + preview image + description, correlated) instead of
# a generic section.
readonly DIAGRAM_DIR_GLOB="*[Dd]iagram*"

# Large separators (kept greppable and visually unmistakable for LLMs).
readonly SEP_MAJOR="=========================================================================="
readonly SEP_FILE="============================================================"
readonly SEP_SUB="------------------------------------------------------------"

# Tree-drawing glyphs. Defaults match the `tree` command (Unicode box-drawing).
# ASCII fallbacks are shown in comments for strictly non-UTF-8 pipelines.
readonly TREE_BRANCH="├── "   # ASCII: "|-- "
readonly TREE_LAST="└── "     # ASCII: "`-- "
readonly TREE_PIPE="│   "     # ASCII: "|   "
readonly TREE_BLANK="    "     # ASCII: "    "


###############################################################################
# ARGUMENT PARSING
###############################################################################

show_help() { sed -n '2,45p' "$0" | sed 's/^#\{0,1\} \{0,1\}//'; }

FORMAT="md"
OUTPUT_ARG=""
JSON_SIDECAR=0
PROJECT_ROOT_ARG=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)     show_help; exit 0 ;;
        -o|--output)   [[ $# -ge 2 ]] || { echo "ERROR: $1 needs an argument." >&2; exit 2; }
                       OUTPUT_ARG="$2"; shift 2 ;;
        --output=*)    OUTPUT_ARG="${1#*=}"; shift ;;
        -f|--format)   [[ $# -ge 2 ]] || { echo "ERROR: $1 needs an argument." >&2; exit 2; }
                       FORMAT="$2"; shift 2 ;;
        --format=*)    FORMAT="${1#*=}"; shift ;;
        --json-sidecar) JSON_SIDECAR=1; shift ;;
        --)            shift; break ;;
        -*)            echo "ERROR: unknown option '$1'." >&2; exit 2 ;;
        *)             if [[ -z "$PROJECT_ROOT_ARG" ]]; then PROJECT_ROOT_ARG="$1"; shift
                       else echo "ERROR: unexpected argument '$1'." >&2; exit 2; fi ;;
    esac
done
# Any leftover positional after `--`.
if [[ $# -gt 0 && -z "$PROJECT_ROOT_ARG" ]]; then PROJECT_ROOT_ARG="$1"; fi
PROJECT_ROOT_ARG="${PROJECT_ROOT_ARG:-.}"

case "$FORMAT" in
    md|json) : ;;
    *) echo "ERROR: unsupported format '$FORMAT' (use: md | json)." >&2; exit 2 ;;
esac


###############################################################################
# SANITY CHECKS
###############################################################################

# Require Bash new enough for `mapfile -d` (4.4+). Arch ships 5.x.
if (( BASH_VERSINFO[0] < 4 || ( BASH_VERSINFO[0] == 4 && BASH_VERSINFO[1] < 4 ) )); then
    echo "ERROR: this script needs Bash 4.4 or newer (found ${BASH_VERSION})." >&2
    exit 1
fi

if [[ ! -d "$PROJECT_ROOT_ARG" ]]; then
    echo "ERROR: project root '$PROJECT_ROOT_ARG' does not exist or is not a directory." >&2
    exit 1
fi


###############################################################################
# SMALL HELPERS
###############################################################################

# Absolute path of an existing dir, or of a (possibly not-yet-existing) file.
to_abs() {
    local p="$1"
    if [[ -d "$p" ]]; then
        ( cd -- "$p" && pwd )
    else
        local dir base
        dir="$(dirname -- "$p")"
        base="$(basename -- "$p")"
        printf '%s/%s\n' "$( cd -- "$dir" && pwd )" "$base"
    fi
}

lc() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

# Lower-cased extension of a filename ("" if none).
ext_of() {
    local name="$1"
    case "$name" in
        *.*) lc "${name##*.}" ;;
        *)   printf '' ;;
    esac
}

# ext_in_list "md" "${FULLTEXT_EXTS[@]}"  ->  0 if present.
ext_in_list() {
    local needle="$1"; shift
    local e
    for e in "$@"; do
        [[ "$needle" == "$e" ]] && return 0
    done
    return 1
}

# Top-level section a relative path belongs to ("(root)" for root-level files).
top_section_of() {
    local rel="$1"
    if [[ "$rel" == */* ]]; then printf '%s' "${rel%%/*}"; else printf '(root)'; fi
}

# Pretty section name: strip a leading numeric prefix, underscores -> spaces.
#   "05_Persistent_Context" -> "Persistent Context"
#   "(root)"                -> "General (project root)"
section_pretty() {
    local s="$1"
    if [[ "$s" == "(root)" ]]; then printf 'General (project root)'; return; fi
    s="${s#[0-9]*_}"          # drop leading "NN_"
    s="${s//_/ }"             # underscores to spaces
    printf '%s' "$s"
}

# UPPER-CASE section banner label.
section_upper() { printf '%s' "$(section_pretty "$1")" | tr '[:lower:]' '[:upper:]'; }

# Does a section name denote the diagrams area?
is_diagram_section() { [[ "$1" == $DIAGRAM_DIR_GLOB ]]; }

# Whether a path should be ignored entirely (0 = ignore).
should_ignore() {
    local path="$1" name
    name="$(basename -- "$path")"

    # Skip symlinks (prevents infinite loops via symlinked dirs).
    [[ -L "$path" ]] && return 0
    # Skip hidden names (covers .git, .obsidian, .gitignore, dot-files, ...).
    case "$name" in .*) return 0 ;; esac
    # Skip any of this tool's own output artifacts (current + default md/json),
    # so switching formats never causes a prior output to be ingested.
    local reserved
    for reserved in "${RESERVED_OUTPUTS[@]}"; do
        [[ "$name" == "$reserved" ]] && return 0
    done

    if [[ -d "$path" ]]; then
        local d
        for d in "${IGNORE_DIRS[@]}"; do
            [[ "$name" == "$d" ]] && return 0
        done
        return 1
    fi

    local pat
    for pat in "${IGNORE_FILE_GLOBS[@]}"; do
        # shellcheck disable=SC2254   # $pat is intentionally a glob
        case "$name" in $pat) return 0 ;; esac
    done
    return 1
}

# Extract a version token like "1.0" from a filename ("" if none). Used to
# correlate a diagram's .drawio / preview image / description across their
# differing names (e.g. 1.0BlackAgentDiagram.drawio <-> V1.0Diagram.png).
version_token() {
    local base="${1%.*}"      # drop extension
    if [[ "$base" =~ ([0-9]+\.[0-9]+) ]]; then printf '%s' "${BASH_REMATCH[1]}"; else printf ''; fi
}

# Normalised alphanumeric key (fallback when there is no version token).
normalize_key() {
    local s; s="$(lc "$1")"; s="${s%.*}"; s="${s//[^a-z0-9]/}"; printf '%s' "$s"
}

# Correlation key for a diagram-related file: prefer version token, else name.
diagram_key() {
    local tok; tok="$(version_token "$1")"
    if [[ -n "$tok" ]]; then printf 'v:%s' "$tok"; else printf 'n:%s' "$(normalize_key "$1")"; fi
}

# JSON string escaper (order matters: backslash first).
json_str() {
    local s="$1"
    s="${s//\\/\\\\}"; s="${s//\"/\\\"}"
    s="${s//$'\t'/\\t}"; s="${s//$'\r'/\\r}"; s="${s//$'\n'/\\n}"
    printf '"%s"' "$s"
}
json_bool() { if [[ "$1" == "1" || "$1" == "true" ]]; then printf 'true'; else printf 'false'; fi; }


###############################################################################
# PHASE 1 - COLLECT : global model populated by the single directory walk
###############################################################################

COUNT_DIRS=0 COUNT_FILES=0 COUNT_MD=0 COUNT_DRAWIO=0 COUNT_IMG=0 COUNT_OTHER=0

# Basenames of every artifact this tool may emit; never ingested during a walk.
# Populated in main() once the output path is known.
RESERVED_OUTPUTS=()

# Ordered file/dir inventory (two parallel arrays), in strict hierarchy order.
INV_PATH=()          # relative path
INV_KIND=()          # dir | markdown | drawio | image | other

# Ordered list of top-level directory names (the semantic sections).
TOP_SECTIONS=()

# Pre-rendered directory tree fragment (filled during the walk).
TREE_TMP="$(mktemp)"

# Diagram model (parallel arrays), filled by collect_diagrams().
DIAGRAM_SECTION=""
DIA_DRAWIO=() DIA_PREVIEW=() DIA_DESC=()
DIA_UNMATCHED_IMG=() DIA_UNMATCHED_DESC=()

# Provenance metadata, filled by collect_git() / detect_version() / main.
GIT_IS_REPO=0 GIT_BRANCH="" GIT_COMMIT="" GIT_COMMIT_SHORT="" GIT_DIRTY=0 GIT_DESCRIBE=""
VERSION_STRING="unversioned"
GEN_ISO="" GEN_DATE="" GEN_TIME=""

# Temp files created later (kept here so cleanup can always see them).
BODY_TMP=""
SIDE_TMP=""

# This tool's own output artifacts, excluded from the walk (populated in main).
RESERVED_OUTPUTS=()

# Clean up temp files on exit WITHOUT clobbering the real exit status.
cleanup() {
    local status=$?
    rm -f -- "$TREE_TMP" ${BODY_TMP:+"$BODY_TMP"} ${SIDE_TMP:+"$SIDE_TMP"}
    exit "$status"
}
trap cleanup EXIT

# ---------------------------------------------------------------------------
# walk : one recursive pass that fills the inventory, the tree and the counts.
#
#   $1 dir (relative to root; "." for root)   $2 tree prefix   $3 depth
#
# Uses a process substitution ( < <(...) ) rather than a `find | while` pipe so
# the loop runs in THIS shell and the global arrays/counters actually update.
# `sort -V` gives natural ordering ("2" before "10") for numbered docs.
# ---------------------------------------------------------------------------
walk() {
    local dir="$1" tree_prefix="$2" depth="$3"

    local -a children=()
    mapfile -d '' children < <(
        find "$dir" -mindepth 1 -maxdepth 1 -print0 2>/dev/null | LC_ALL=C sort -z -V
    )

    local -a kept=()
    local child
    for child in "${children[@]}"; do
        should_ignore "$child" || kept+=("$child")
    done

    local total=${#kept[@]} index=0
    for child in "${kept[@]}"; do
        local is_last=0
        if (( index == total - 1 )); then is_last=1; fi

        local name rel
        name="$(basename -- "$child")"
        rel="${child#./}"

        # Tree line.
        local connector="$TREE_BRANCH"
        if (( is_last )); then connector="$TREE_LAST"; fi
        printf '%s%s%s\n' "$tree_prefix" "$connector" "$name" >> "$TREE_TMP"

        if [[ -d "$child" ]]; then
            COUNT_DIRS=$(( COUNT_DIRS + 1 ))
            INV_PATH+=("$rel"); INV_KIND+=("dir")
            if (( depth == 0 )); then TOP_SECTIONS+=("$name"); fi
            local child_prefix="${tree_prefix}${TREE_PIPE}"
            if (( is_last )); then child_prefix="${tree_prefix}${TREE_BLANK}"; fi
            walk "$child" "$child_prefix" "$(( depth + 1 ))"
        else
            COUNT_FILES=$(( COUNT_FILES + 1 ))
            local ext kind; ext="$(ext_of "$name")"
            if ext_in_list "$ext" "${FULLTEXT_EXTS[@]}"; then
                kind="markdown"; COUNT_MD=$(( COUNT_MD + 1 ))
            elif [[ "$ext" == "drawio" ]]; then
                kind="drawio"; COUNT_DRAWIO=$(( COUNT_DRAWIO + 1 ))
            elif ext_in_list "$ext" "${IMAGE_EXTS[@]}"; then
                kind="image"; COUNT_IMG=$(( COUNT_IMG + 1 ))
            else
                kind="other"; COUNT_OTHER=$(( COUNT_OTHER + 1 ))
            fi
            INV_PATH+=("$rel"); INV_KIND+=("$kind")
        fi

        index=$(( index + 1 ))
    done
}

# ---------------------------------------------------------------------------
# collect_diagrams : correlate .drawio files with preview images and
# description markdown within the diagram section, by version token (fallback:
# normalised name). Anything unmatched is preserved in the *_UNMATCHED_* lists.
# ---------------------------------------------------------------------------
collect_diagrams() {
    local s
    for s in "${TOP_SECTIONS[@]}"; do
        if is_diagram_section "$s"; then DIAGRAM_SECTION="$s"; break; fi
    done
    [[ -z "$DIAGRAM_SECTION" ]] && return 0

    local -a draw=() img=() desc=()
    local i p k top
    for i in "${!INV_PATH[@]}"; do
        p="${INV_PATH[$i]}"; k="${INV_KIND[$i]}"
        top="$(top_section_of "$p")"
        [[ "$top" == "$DIAGRAM_SECTION" ]] || continue
        case "$k" in
            drawio)   draw+=("$p") ;;
            image)    img+=("$p") ;;
            markdown) desc+=("$p") ;;
        esac
    done

    local -a img_used=() desc_used=()
    local n
    for (( n=0; n<${#img[@]};  n++ )); do img_used[$n]=0;  done
    for (( n=0; n<${#desc[@]}; n++ )); do desc_used[$n]=0; done

    local d dkey found_img found_desc
    for d in "${draw[@]}"; do
        dkey="$(diagram_key "$(basename -- "$d")")"
        found_img=""; found_desc=""
        for (( n=0; n<${#img[@]}; n++ )); do
            if [[ "${img_used[$n]}" == "0" && "$(diagram_key "$(basename -- "${img[$n]}")")" == "$dkey" ]]; then
                found_img="${img[$n]}"; img_used[$n]=1; break
            fi
        done
        for (( n=0; n<${#desc[@]}; n++ )); do
            if [[ "${desc_used[$n]}" == "0" && "$(diagram_key "$(basename -- "${desc[$n]}")")" == "$dkey" ]]; then
                found_desc="${desc[$n]}"; desc_used[$n]=1; break
            fi
        done
        DIA_DRAWIO+=("$d"); DIA_PREVIEW+=("$found_img"); DIA_DESC+=("$found_desc")
    done

    for (( n=0; n<${#img[@]};  n++ )); do
        if [[ "${img_used[$n]}"  == "0" ]]; then DIA_UNMATCHED_IMG+=("${img[$n]}");   fi
    done
    for (( n=0; n<${#desc[@]}; n++ )); do
        if [[ "${desc_used[$n]}" == "0" ]]; then DIA_UNMATCHED_DESC+=("${desc[$n]}"); fi
    done
}

# Count files (and markdown) in a section -> echoes "FILES MARKDOWN".
count_section() {
    local sec="$1" i k s files=0 md=0
    for i in "${!INV_PATH[@]}"; do
        k="${INV_KIND[$i]}"
        [[ "$k" == "dir" ]] && continue
        s="$(top_section_of "${INV_PATH[$i]}")"
        if [[ "$s" == "$sec" ]]; then
            files=$(( files + 1 ))
            if [[ "$k" == "markdown" ]]; then md=$(( md + 1 )); fi
        fi
    done
    printf '%s %s' "$files" "$md"
}

# True if any root-level (section "(root)") files exist.
has_root_files() {
    local i k s
    for i in "${!INV_PATH[@]}"; do
        k="${INV_KIND[$i]}"
        [[ "$k" == "dir" ]] && continue
        s="$(top_section_of "${INV_PATH[$i]}")"
        [[ "$s" == "(root)" ]] && return 0
    done
    return 1
}

collect_git() {
    command -v git >/dev/null 2>&1 || return 0
    if git -C "$PROJECT_ROOT_ABS" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        GIT_IS_REPO=1
        GIT_BRANCH="$(git -C "$PROJECT_ROOT_ABS" rev-parse --abbrev-ref HEAD 2>/dev/null || echo '')"
        GIT_COMMIT="$(git -C "$PROJECT_ROOT_ABS" rev-parse HEAD 2>/dev/null || echo '')"
        GIT_COMMIT_SHORT="$(git -C "$PROJECT_ROOT_ABS" rev-parse --short HEAD 2>/dev/null || echo '')"
        GIT_DESCRIBE="$(git -C "$PROJECT_ROOT_ABS" describe --tags --always --dirty 2>/dev/null || echo '')"
        if [[ -n "$(git -C "$PROJECT_ROOT_ABS" status --porcelain 2>/dev/null || echo '')" ]]; then
            GIT_DIRTY=1
        fi
    fi
    return 0
}

detect_version() {
    if [[ -f "$PROJECT_ROOT_ABS/VERSION" ]]; then
        VERSION_STRING="$(head -n1 -- "$PROJECT_ROOT_ABS/VERSION" 2>/dev/null || echo 'unversioned')"
        VERSION_STRING="${VERSION_STRING//[$'\r\n']/}"
    elif [[ "$GIT_IS_REPO" == "1" && -n "$GIT_DESCRIBE" ]]; then
        VERSION_STRING="$GIT_DESCRIBE"
    fi
}


###############################################################################
# PHASE 2 - RENDER (Markdown) : small banner/file helpers + section writers
###############################################################################

open_block()  { printf '%s\n%s\n%s\n\n' "$SEP_MAJOR" "$1" "$SEP_MAJOR"; }
close_block() { printf '\n%s\nEND %s\n%s\n\n\n' "$SEP_MAJOR" "$1" "$SEP_MAJOR"; }

# Per-file metadata line (Lines uses newline count; Size in bytes).
file_meta_line() {
    local f="$1" kind="$2" lines bytes
    lines="$(wc -l < "$f" 2>/dev/null || echo '?')"; lines="${lines//[[:space:]]/}"
    bytes="$(wc -c < "$f" 2>/dev/null || echo '?')"; bytes="${bytes//[[:space:]]/}"
    printf 'Type: %s | Lines: %s | Size: %s bytes\n' "$kind" "$lines" "$bytes"
}

# Embed one file, wrapped in explicit BEGIN/END banners (path echoed at both
# ends so an LLM can anchor to either boundary inside a huge context).
emit_file() {
    local f="$1" kind="$2"
    printf '%s\n' "$SEP_FILE"
    printf 'BEGIN FILE\n'
    printf 'Path: %s\n' "$f"
    file_meta_line "$f" "$kind"
    printf '%s\n\n' "$SEP_FILE"
    if ! cat -- "$f"; then printf '[[ ERROR: could not read file: %s ]]\n' "$f"; fi
    printf '\n%s\n' "$SEP_FILE"
    printf 'END FILE\n'
    printf 'Path: %s\n' "$f"
    printf '%s\n\n' "$SEP_FILE"
}

render_summary() {
    open_block "PROJECT SUMMARY"
    printf 'Project statistics\n'
    printf '  Folders            : %s\n' "$COUNT_DIRS"
    printf '  Files              : %s\n' "$COUNT_FILES"
    printf '  Markdown files     : %s\n' "$COUNT_MD"
    printf '  Diagrams (.drawio) : %s\n' "$COUNT_DRAWIO"
    printf '  Images             : %s\n' "$COUNT_IMG"
    printf '  Other files        : %s\n' "$COUNT_OTHER"
    printf '\n'
    printf 'Per top-level area\n'
    local sec pretty pair files md
    if has_root_files; then
        pair="$(count_section "(root)")"; files="${pair% *}"; md="${pair#* }"
        printf '  %-22s : %s files (%s markdown)\n' "$(section_pretty "(root)")" "$files" "$md"
    fi
    for sec in "${TOP_SECTIONS[@]}"; do
        pair="$(count_section "$sec")"; files="${pair% *}"; md="${pair#* }"
        pretty="$(section_pretty "$sec")"
        printf '  %-22s : %s files (%s markdown)\n' "$pretty" "$files" "$md"
    done
    close_block "PROJECT SUMMARY"
}

render_metadata() {
    open_block "PROJECT METADATA"
    printf 'Generated at (UTC) : %s\n' "$GEN_ISO"
    printf 'Generation date    : %s\n' "$GEN_DATE"
    printf 'Generation time    : %s\n' "$GEN_TIME"
    printf 'Project name       : %s\n' "$PROJECT_LABEL"
    printf 'Project root       : %s\n' "$PROJECT_ROOT_ABS"
    printf 'Project version    : %s\n' "$VERSION_STRING"
    if [[ "$GIT_IS_REPO" == "1" ]]; then
        printf 'Git repository     : yes\n'
        printf 'Git branch         : %s\n' "${GIT_BRANCH:-?}"
        printf 'Git commit         : %s\n' "${GIT_COMMIT:-?}"
        printf 'Git commit (short) : %s\n' "${GIT_COMMIT_SHORT:-?}"
        printf 'Git describe       : %s\n' "${GIT_DESCRIBE:-?}"
        printf 'Working tree       : %s\n' "$( [[ "$GIT_DIRTY" == "1" ]] && echo 'dirty (uncommitted changes)' || echo 'clean' )"
    else
        printf 'Git repository     : no (or git unavailable)\n'
    fi
    printf 'Builder tool       : build_context.sh v%s\n' "$SCRIPT_VERSION"
    close_block "PROJECT METADATA"
}

render_overview() {
    open_block "PROJECT OVERVIEW"
    cat <<OVERVIEW
This document is a complete, self-contained context snapshot of the
${PROJECT_LABEL} project, generated for consumption by Large Language Models.

How to read this document
  - PROJECT SUMMARY and PROJECT METADATA give the project's scale and provenance.
  - PROJECT TREE shows the full directory structure (every kept file appears here).
  - The project is then presented as an ordered series of SECTIONS, one per
    top-level area. Each section is delimited by:
        ${SEP_MAJOR}
        SECTION: <NAME>            ... and closed by ...      END SECTION: <NAME>
        ${SEP_MAJOR}
  - Inside a section, every embedded file is wrapped by:
        BEGIN FILE  /  Path: <relative/path>       ... content ...      END FILE
    The text between BEGIN FILE and END FILE is the file's exact, unmodified
    content. Paths are always relative to the project root.
  - Diagrams are described, not dumped: each shows its source .drawio file, an
    optional preview image reference, and an optional textual description.
  - Ignored artifacts (.git, node_modules, backups, temp files, archives,
    hidden files) are excluded.

Read top-to-bottom for full understanding, or jump to any SECTION / FILE using
the banners above as anchors.

Section index (in order of appearance)
OVERVIEW
    if has_root_files; then printf '  - %s\n' "$(section_pretty "(root)")"; fi
    local sec
    for sec in "${TOP_SECTIONS[@]}"; do
        if is_diagram_section "$sec"; then
            printf '  - %s  [diagrams]\n' "$(section_pretty "$sec")"
        else
            printf '  - %s\n' "$(section_pretty "$sec")"
        fi
    done
    close_block "PROJECT OVERVIEW"
}

render_tree() {
    open_block "PROJECT TREE"
    printf '%s\n' "$PROJECT_LABEL"
    if [[ -s "$TREE_TMP" ]]; then cat -- "$TREE_TMP"; fi
    printf '\n%s directories, %s files\n' "$COUNT_DIRS" "$COUNT_FILES"
    close_block "PROJECT TREE"
}

# Generic section: embed markdown in full, reference images/diagrams/others.
render_generic_section() {
    local sec="$1" title
    title="SECTION: $(section_upper "$sec")"
    open_block "$title"
    printf 'Source directory: %s\n\n' "$( [[ "$sec" == "(root)" ]] && echo '(project root)' || echo "$sec" )"

    local i p k top emitted=0
    for i in "${!INV_PATH[@]}"; do
        p="${INV_PATH[$i]}"; k="${INV_KIND[$i]}"
        [[ "$k" == "dir" ]] && continue
        top="$(top_section_of "$p")"
        [[ "$top" == "$sec" ]] || continue
        emitted=1
        case "$k" in
            markdown) emit_file "$p" "markdown" ;;
            image)    printf 'Image (path only):\n%s\n\n' "$p" ;;
            drawio)   printf 'Diagram file (XML omitted):\n%s\n\n' "$p" ;;
            *)        printf 'File (path only):\n%s\n\n' "$p" ;;
        esac
    done
    if (( ! emitted )); then printf '(no files in this section)\n\n'; fi
    close_block "$title"
}

# Special DIAGRAMS section: correlated drawio + preview + description.
render_diagrams_section() {
    open_block "SECTION: DIAGRAMS"
    printf 'Source directory: %s\n\n' "$DIAGRAM_SECTION"
    printf 'Each diagram below lists its editable source (.drawio, XML omitted),\n'
    printf 'an optional rendered preview image, and an optional description whose\n'
    printf 'full text is embedded.\n\n'

    local n total="${#DIA_DRAWIO[@]}"
    if (( total == 0 )); then
        printf '(no .drawio diagrams found in this section)\n\n'
    fi
    for (( n=0; n<total; n++ )); do
        local d="${DIA_DRAWIO[$n]}" prev="${DIA_PREVIEW[$n]}" desc="${DIA_DESC[$n]}"
        local tok; tok="$(version_token "$(basename -- "$d")")"
        printf '%s\n' "$SEP_SUB"
        if [[ -n "$tok" ]]; then printf 'DIAGRAM  (version %s)\n' "$tok"; else printf 'DIAGRAM\n'; fi
        printf '%s\n' "$SEP_SUB"
        printf 'Source file:\n%s\n(Draw.io XML omitted -- open in diagrams.net)\n\n' "$d"
        if [[ -n "$prev" ]]; then printf 'Preview image:\n%s\n\n' "$prev"
        else printf 'Preview image:\n(none found)\n\n'; fi
        if [[ -n "$desc" ]]; then
            printf 'Description:\n'
            emit_file "$desc" "markdown"
        else
            printf 'Description:\n(none found)\n\n'
        fi
    done

    # Preserve anything not linked to a diagram so nothing is lost.
    if (( ${#DIA_UNMATCHED_IMG[@]} > 0 || ${#DIA_UNMATCHED_DESC[@]} > 0 )); then
        printf '%s\n' "$SEP_SUB"
        printf 'UNLINKED DIAGRAM ASSETS\n'
        printf '%s\n\n' "$SEP_SUB"
        local x
        for x in "${DIA_UNMATCHED_IMG[@]}";  do printf 'Image (path only):\n%s\n\n' "$x"; done
        for x in "${DIA_UNMATCHED_DESC[@]}"; do
            printf 'Description (unlinked):\n'
            emit_file "$x" "markdown"
        done
    fi
    close_block "SECTION: DIAGRAMS"
}

render_end() {
    printf '%s\n%s\n%s\n\n' "$SEP_MAJOR" "END OF CONTEXT" "$SEP_MAJOR"
    printf 'This is the complete %s project context. Nothing follows this marker.\n' "$PROJECT_LABEL"
    printf 'Generated %s by build_context.sh v%s.\n\n' "$GEN_ISO" "$SCRIPT_VERSION"
    printf '%s\n' "$SEP_MAJOR"
}

render_markdown() {
    render_summary
    render_metadata
    render_overview
    render_tree
    if has_root_files; then render_generic_section "(root)"; fi
    local sec
    for sec in "${TOP_SECTIONS[@]}"; do
        if is_diagram_section "$sec"; then render_diagrams_section
        else render_generic_section "$sec"; fi
    done
    render_end
}


###############################################################################
# PHASE 2 - RENDER (JSON) : same model, different serialisation
###############################################################################
# Demonstrates the collect/render split: this reads ONLY the model built in
# phase 1. A YAML renderer would be added exactly the same way (see stub).

render_json() {
    printf '{\n'
    printf '  "tool": { "name": "build_context.sh", "version": %s },\n' "$(json_str "$SCRIPT_VERSION")"
    printf '  "generated_at": %s,\n' "$(json_str "$GEN_ISO")"
    printf '  "project_name": %s,\n' "$(json_str "$PROJECT_LABEL")"
    printf '  "project_root": %s,\n' "$(json_str "$PROJECT_ROOT_ABS")"
    printf '  "project_version": %s,\n' "$(json_str "$VERSION_STRING")"

    printf '  "git": { "is_repo": %s' "$(json_bool "$GIT_IS_REPO")"
    if [[ "$GIT_IS_REPO" == "1" ]]; then
        printf ', "branch": %s, "commit": %s, "commit_short": %s, "dirty": %s, "describe": %s' \
            "$(json_str "$GIT_BRANCH")" "$(json_str "$GIT_COMMIT")" \
            "$(json_str "$GIT_COMMIT_SHORT")" "$(json_bool "$GIT_DIRTY")" "$(json_str "$GIT_DESCRIBE")"
    fi
    printf ' },\n'

    printf '  "stats": { "folders": %s, "files": %s, "markdown": %s, "diagrams": %s, "images": %s, "other": %s },\n' \
        "$COUNT_DIRS" "$COUNT_FILES" "$COUNT_MD" "$COUNT_DRAWIO" "$COUNT_IMG" "$COUNT_OTHER"

    # sections
    printf '  "sections": [\n'
    local first=1 sec pair files md
    emit_section_json() {
        local s="$1"
        local p; p="$(count_section "$s")"
        if (( ! first )); then printf ',\n'; fi
        first=0
        printf '    { "key": %s, "name": %s, "files": %s, "markdown": %s, "is_diagram": %s }' \
            "$(json_str "$s")" "$(json_str "$(section_pretty "$s")")" \
            "${p% *}" "${p#* }" "$( is_diagram_section "$s" && echo true || echo false )"
    }
    if has_root_files; then emit_section_json "(root)"; fi
    for sec in "${TOP_SECTIONS[@]}"; do emit_section_json "$sec"; done
    printf '\n  ],\n'

    # files inventory
    printf '  "files": [\n'
    first=1
    local i p k
    for i in "${!INV_PATH[@]}"; do
        k="${INV_KIND[$i]}"
        [[ "$k" == "dir" ]] && continue
        p="${INV_PATH[$i]}"
        if (( ! first )); then printf ',\n'; fi
        first=0
        printf '    { "path": %s, "kind": %s, "section": %s }' \
            "$(json_str "$p")" "$(json_str "$k")" "$(json_str "$(top_section_of "$p")")"
    done
    printf '\n  ],\n'

    # diagrams
    printf '  "diagrams": [\n'
    first=1
    local n
    for (( n=0; n<${#DIA_DRAWIO[@]}; n++ )); do
        if (( ! first )); then printf ',\n'; fi
        first=0
        printf '    { "drawio": %s, "preview": %s, "description": %s }' \
            "$(json_str "${DIA_DRAWIO[$n]}")" "$(json_str "${DIA_PREVIEW[$n]}")" "$(json_str "${DIA_DESC[$n]}")"
    done
    printf '\n  ]\n'
    printf '}\n'
}

# YAML renderer stub -- intentionally left as an extension point. Adding it is
# the same shape as render_json: read the phase-1 model, print YAML. Wire it
# into the format dispatch in main() and the --format validation above.
render_yaml() {
    echo "ERROR: YAML output is not implemented yet (see render_yaml stub)." >&2
    return 1
}


###############################################################################
# MAIN
###############################################################################

# Resolve absolute paths BEFORE changing directory.
PROJECT_ROOT_ABS="$(to_abs "$PROJECT_ROOT_ARG")"
ROOT_NAME="$(basename -- "$PROJECT_ROOT_ABS")"
if [[ -z "$PROJECT_LABEL" ]]; then PROJECT_LABEL="$ROOT_NAME"; fi

# Output path (default lives inside the project root).
if [[ -n "$OUTPUT_ARG" ]]; then
    OUTPUT_FILE="$(to_abs "$OUTPUT_ARG")"
else
    OUTPUT_FILE="$PROJECT_ROOT_ABS/$DEFAULT_OUTPUT_NAME"
fi
OUTPUT_BASENAME="$(basename -- "$OUTPUT_FILE")"
OUTPUT_DIR="$(dirname -- "$OUTPUT_FILE")"

# Every artifact this tool may emit (current output + its json sidecar, plus the
# default names) so switching -f/-o never causes a prior output to be ingested.
RESERVED_OUTPUTS=(
    "$OUTPUT_BASENAME"
    "${OUTPUT_BASENAME%.*}.json"
    "$DEFAULT_OUTPUT_NAME"
    "${DEFAULT_OUTPUT_NAME%.md}.json"
)

# Everything this tool might emit -- excluded from traversal so no prior run's
# output (in any format) is ever ingested as project content.
RESERVED_OUTPUTS=(
    "$OUTPUT_BASENAME"
    "${OUTPUT_BASENAME%.*}.json"
    "$DEFAULT_OUTPUT_NAME"
    "${DEFAULT_OUTPUT_NAME%.md}.json"
)

# Provenance (collected before the walk; git/version are cheap and offline).
GEN_ISO="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
GEN_DATE="$(date '+%Y-%m-%d')"
GEN_TIME="$(date '+%H:%M:%S %Z')"
collect_git
detect_version

# Work relative to the project root so every emitted path is relative.
cd -- "$PROJECT_ROOT_ABS"

# ---- PHASE 1: COLLECT ----
walk "." "" 0
collect_diagrams

# ---- PHASE 2: RENDER ----
# Build in a temp file in the SAME directory as the output for an atomic rename.
# (Created AFTER the walk so it can never be swept into the traversal.)
BODY_TMP="$(mktemp -- "${OUTPUT_DIR}/${DEFAULT_OUTPUT_NAME}.tmp.XXXXXX")"

case "$FORMAT" in
    md)   render_markdown > "$BODY_TMP" ;;
    json) render_json     > "$BODY_TMP" ;;
esac
mv -f -- "$BODY_TMP" "$OUTPUT_FILE"
BODY_TMP=""

# Optional JSON sidecar alongside a Markdown build.
if [[ "$JSON_SIDECAR" == "1" && "$FORMAT" == "md" ]]; then
    SIDE_FILE="${OUTPUT_FILE%.md}.json"
    case "$SIDE_FILE" in *.json) : ;; *) SIDE_FILE="${OUTPUT_FILE}.json" ;; esac
    SIDE_TMP="$(mktemp -- "${OUTPUT_DIR}/$(basename -- "$SIDE_FILE").tmp.XXXXXX")"
    render_json > "$SIDE_TMP"
    mv -f -- "$SIDE_TMP" "$SIDE_FILE"
    SIDE_TMP=""
    echo "Wrote JSON sidecar: $SIDE_FILE"
fi

echo "Done. Wrote: $OUTPUT_FILE  (format: $FORMAT)"
echo "  folders: $COUNT_DIRS | files: $COUNT_FILES | markdown: $COUNT_MD | diagrams: $COUNT_DRAWIO"
