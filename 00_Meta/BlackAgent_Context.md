==========================================================================
PROJECT SUMMARY
==========================================================================

Project statistics
  Folders            : 9
  Files              : 47
  Markdown files     : 44
  Diagrams (.drawio) : 1
  Images             : 1
  Other files        : 1

Per top-level area
  General (project root) : 1 files (1 markdown)
  Foundations            : 4 files (4 markdown)
  Objects                : 30 files (30 markdown)
  Components             : 8 files (8 markdown)
  Diagram                : 3 files (1 markdown)
  scripts                : 1 files (0 markdown)

==========================================================================
END PROJECT SUMMARY
==========================================================================


==========================================================================
PROJECT METADATA
==========================================================================

Generated at (UTC) : 2026-07-23T13:18:06Z
Generation date    : 2026-07-23
Generation time    : 15:18:06 CEST
Project name       : BlackAgent
Project root       : /home/boris/Desktop/_/ObsidianVaults/BlackAgent
Project version    : ce8cd4b
Git repository     : yes
Git branch         : main
Git commit         : ce8cd4b0a9c2879a8fe67fe1ce978766c2ef6b10
Git commit (short) : ce8cd4b
Git describe       : ce8cd4b
Working tree       : clean
Builder tool       : build_context.sh v2.0.0

==========================================================================
END PROJECT METADATA
==========================================================================


==========================================================================
PROJECT OVERVIEW
==========================================================================

This document is a complete, self-contained context snapshot of the
BlackAgent project, generated for consumption by Large Language Models.

How to read this document
  - PROJECT SUMMARY and PROJECT METADATA give the project's scale and provenance.
  - PROJECT TREE shows the full directory structure (every kept file appears here).
  - The project is then presented as an ordered series of SECTIONS, one per
    top-level area. Each section is delimited by:
        ==========================================================================
        SECTION: <NAME>            ... and closed by ...      END SECTION: <NAME>
        ==========================================================================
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
  - General (project root)
  - Foundations
  - Objects
  - Components
  - Diagram  [diagrams]
  - scripts

==========================================================================
END PROJECT OVERVIEW
==========================================================================


==========================================================================
PROJECT TREE
==========================================================================

BlackAgent
├── 01_Foundations
│   ├── 01_Vision.md
│   ├── 02_Manifesto.md
│   ├── 03_Development Philosophy.md
│   └── 04_Development Hierarchy.md
├── 02_Objects
│   ├── 00_Overview.md
│   ├── 01_Request.md
│   ├── 02_Workflow
│   │   ├── 00_Workflow Overview.md
│   │   ├── 01_Request Anchor.md
│   │   ├── 02_Artifact Index.md
│   │   ├── 03_Knowledge Base.md
│   │   ├── 04_Operational Frame.md
│   │   ├── 05_Decision Criteria.md
│   │   ├── 06_Action Constraints.md
│   │   ├── 07_Output Constraints.md
│   │   ├── 08_Plan.md
│   │   └── 99_Workflow Open Questions.md
│   ├── 03_JASP
│   │   ├── 01_JASP Overview.md
│   │   ├── 02_Operational Environment.md
│   │   ├── 03_Goal.md
│   │   ├── 04_Constraints.md
│   │   ├── 05_Required Output.md
│   │   └── Examples
│   │       ├── Test Case 01 - Digital Forensics.md
│   │       ├── Test Case 02 - Penetration Testing.md
│   │       ├── Test Case 03 - Incident Response.md
│   │       ├── Test Case 04 - Pentesting.md
│   │       └── Test Case 05 — Chaos Test.md
│   ├── 04_Validation Result.md
│   ├── 05_Execution Result.md
│   ├── 06_Framework Response.md
│   ├── 07_Human Response.md
│   └── 08_Persistent Context
│       ├── 01_Session.md
│       ├── 02_State.md
│       ├── 03_History.md
│       └── 04_Loop History.md
├── 03_Components
│   ├── 01_Boris.md
│   ├── 02_Agent.md
│   ├── 03_Planner.md
│   ├── 04_Workflow Validator.md
│   ├── 05_Executor.md
│   ├── 06_JASP Formatter.md
│   ├── 07_LLM.md
│   └── 08_Human Response Builder.md
├── 04_Diagram
│   ├── 1.0BlackAgentDiagram.drawio
│   ├── 01_Diagram_V1.0.md
│   └── V1.0Diagram.png
├── Cognitive Bootstrap System.md
└── scripts
    └── build_context.sh

9 directories, 47 files

==========================================================================
END PROJECT TREE
==========================================================================


==========================================================================
SECTION: GENERAL (PROJECT ROOT)
==========================================================================

Source directory: (project root)

============================================================
BEGIN FILE
Path: Cognitive Bootstrap System.md
Type: markdown | Lines: 423 | Size: 14231 bytes
============================================================

# Cognitive Bootstrap System

---

## Stato

🔄 **Draft**

Versione: **0.1**

Tipo: **componente di supporto alla progettazione**

Collocazione proposta: `00_Meta/`

---

# Il problema

Un assistente che riprende BlackAgent senza memoria delle conversazioni precedenti dispone del solo repository.

Il problema non è trovare le informazioni: la documentazione è ordinata e la ricerca semantica funziona.

Il problema è che **la documentazione descrive le decisioni ma non le protegge**.

---

## I tre modi in cui il cold start fallisce

**1. Leggo la documentazione e le credo, senza sapere perché dice ciò che dice**

Trovo scritto che nella Knowledge Base la cancellazione è vietata. In assenza della motivazione, lo interpreto come una convenzione di audit e lo rilasso per efficienza.

Ho appena distrutto la capacità di revisione non-monotona del framework, in perfetta buona fede.

**2. Non distinguo ciò che è deciso da ciò che è in discussione**

Se ogni documento è `Draft v0.1`, tratto tutto come negoziabile e riapro decisioni chiuse.

**3. Ripropongo alternative già scartate**

È il fallimento più costoso e più probabile.

Nella progettazione del Workflow sono state considerate e respinte, con motivazione, almeno queste ipotesi:

- il Workflow come Knowledge Model anziché come modello di stato;
- la partizione del Workflow in corrispondenza 1:1 con le sezioni JaSP;
- V0 e V1 come due stati distinti dell'istanza;
- la persistenza della Priority nel Goal Node;
- il Required Output come sezione autonoma;
- il Persistent Context come secondo ingresso del JaSP Formatter.

Nessuna di queste esclusioni è registrata in un luogo dove un assistente cold-start la incontri **prima** di riproporla.

Tutte sono ipotesi ragionevoli. È esattamente per questo che verranno riproposte.

---

## Osservazione strutturale

> Il repository di BlackAgent soffre dello stesso problema che BlackAgent è stato progettato per risolvere.

Le ipotesi scartate sono **write-only**: prodotte durante la progettazione, mai restituite a chi riprende il lavoro.

I documenti sono impegni **privi di commitment link**: affermano una decisione senza referenziare la credenza che la giustifica.

La conoscenza è **priva di provenienza epistemica**: non distingue ciò che è stato validato da crash test da ciò che è stato assunto.

Questo non è un parallelo retorico. Significa che il sistema di bootstrap **non richiede principi nuovi**: applica alla documentazione l'architettura già validata per il Workflow.

| Workflow | Documentazione |
|---|---|
| Knowledge Base con provenienza | decisioni con evidenza e motivazione |
| Ipotesi ritrattate mai cancellate | alternative scartate registrate |
| Commitment link | ogni documento referenzia la decisione che lo giustifica |
| Artifact Index | riferimenti a crash test e test case, non contenuti inline |
| `JASP = f(Workflow)` | **il payload di bootstrap è generato, non mantenuto** |
| Ignoranza tipizzata | questioni aperte esplicite — già presente come `99_Workflow Open Questions` |
| Scheletro fisso | struttura identica in ogni documento, posizione prevedibile |

---

# Analisi: cosa serve davvero al bootstrap

Il criterio non è l'importanza dell'informazione, ma la **conseguenza della sua assenza nei primi minuti di lavoro**.

---

## Indispensabile prima di scrivere qualunque cosa

| Informazione | Cosa succede se manca |
|---|---|
| Cosa è il progetto, in tre frasi | inquadro male ogni richiesta successiva |
| Gli invarianti portanti | li violo senza accorgermene |
| La mappa degli oggetti e delle loro relazioni | colloco l'informazione nella sezione sbagliata |
| Cosa è congelato e cosa è aperto | riapro decisioni chiuse o tratto come stabile ciò che non lo è |
| Le alternative già scartate | le ripropongo |
| Dove si trova tutto il resto | leggo troppo, o leggo la cosa sbagliata |

Sei voci. Nessuna comprimibile: ognuna corrisponde a un fallimento osservabile.

---

## Recuperabile su richiesta

- specifiche dei campi;
- test case e crash test in forma integrale;
- motivazioni estese delle decisioni non toccate dal lavoro corrente;
- roadmap e fasi future;
- storia dell'evoluzione dei documenti.

---

## Il criterio discriminante

> Va nel payload di bootstrap ciò la cui assenza produce un **errore silenzioso**.
> Va nel recupero su richiesta ciò la cui assenza produce una **domanda**.

Se l'assenza di un'informazione mi porta a chiedere, il sistema funziona.

Se mi porta ad assumere, il sistema ha fallito.

---

# Architettura a livelli

L'errore da evitare è progettare un unico artefatto. Orientarsi e lavorare sono due attività con esigenze opposte: la prima richiede compressione, la seconda precisione.

```
L0   Bootstrap Payload        sempre caricato       ~2.000 token
L1   Decision Record          su area di lavoro     ~200 token/decisione
L2   Documenti di sezione     su richiesta          già esistenti
L3   Evidenze                 su validazione        test case, crash test
L4   Contesto storico         raramente             roadmap, Future, diagrammi
```

Il bootstrap carica **esclusivamente L0**. Tutto il resto è indirizzabile.

---

## L0 — Bootstrap Payload

**Budget: 2.000 token.** Il vincolo è progettuale, non indicativo: un payload che cresce diventa un documento che si scorre invece di leggere, e un documento scorso produce gli stessi errori di uno assente.

**Contenuto**

1. **Identità** — cosa è BlackAgent, in tre frasi
2. **Invarianti portanti** — 5–7 principi, non tutti quelli esistenti. Solo quelli la cui violazione corrompe l'architettura anziché peggiorarla
3. **Mappa degli oggetti** — Workflow, JaSP, componenti, e le relazioni fondamentali
4. **Stato di congelamento** — cosa è consolidato, cosa è in discussione, cosa non esiste ancora
5. **Anti-pattern** — una riga per alternativa scartata, con riferimento alla decisione
6. **Mappa di recupero** — dove chiedere cosa

**Cosa L0 non contiene**

Motivazioni estese, campi, esempi, roadmap, storia.

Contiene **puntatori** alle motivazioni, non le motivazioni.

---

## L1 — Decision Record

È il livello che oggi non esiste, e il più importante.

Ogni decisione architetturale registra:

```
ID              D-nn, stabile, mai riassegnato
Decisione       cosa è stato deciso, in una frase
Alternative     cosa è stato considerato e respinto
Motivazione     perché, in due o tre frasi
Evidenza        crash test, test case o analisi che l'ha prodotta
Condizione      cosa dovrebbe accadere per riaprirla
Documenti       quali file dipendono da questa decisione
```

**Il campo `Condizione` è ciò che distingue questo formato da un changelog.**

Non dichiara una decisione definitiva: dichiara **sotto quali condizioni smette di valere**. È verificabile, e trasforma una decisione da dogma in ipotesi con criterio di falsificazione.

Esempio di forma:

```
D-07  La Priority non è persistita nel Plan

Alternative   persistenza nel Goal Node, ricalcolo pigro con cache
Motivazione   ricalcolata ad ogni iterazione; persisterla introduce
              invalidazione dentro la source of truth, invisibile
              ai validatori di schema
Evidenza      analisi primitivo/derivato · crash test TC03
Condizione    riaprire se il costo di ricalcolo diventasse dominante
              rispetto al ciclo, misurato e non stimato
Documenti     08_Plan · 05_Decision Criteria
```

---

## L2, L3, L4

Già esistenti. Non richiedono modifiche di contenuto, ma acquisiscono front-matter (sezione successiva).

---

# Generazione anziché manutenzione

Un payload di bootstrap scritto a mano è un **secondo modello della verità** che diverge dal primo.

È esattamente il problema che l'architettura Workflow/JaSP evita: JaSP non diverge dal Workflow perché viene **rigenerato**, non aggiornato.

> **L0 = f(repository)**

Stessa disciplina, stessa garanzia. La divergenza diventa impossibile per costruzione anziché dipendere dalla disciplina di chi scrive.

---

## Meccanismo

Ogni documento acquisisce front-matter YAML:

```yaml
---
id: WF-03
titolo: Knowledge Base
livello: L2
oggetto: Workflow
stato: draft
stabilita: consolidata        # consolidata | provvisoria | bloccata
decisioni: [D-03, D-11, D-14]
questioni: [WQ-02, WQ-14, WQ-21, WQ-22]
dipende_da: [WF-00]
---
```

Un compilatore legge il front-matter di tutto il repository e produce L0.

**Costo**: circa dieci righe per documento, più uno script.

**Beneficio**: L0 non può mentire, e la manutenzione di L0 scende a zero.

Il front-matter permette inoltre interrogazioni che oggi richiedono lettura integrale: *quali documenti dipendono da D-07*, *cosa è bloccato su WQ-01*, *cosa è marcato provvisorio*.

---

# Sistema di indirizzamento

Identificatori stabili, mai riassegnati.

| Prefisso | Dominio |
|---|---|
| `D-nn` | decisioni architetturali |
| `WQ-nn` | questioni aperte del Workflow — **già adottato** |
| `P-nn` | principi |
| `TC-nn` | test case |
| `WF-nn` · `JS-nn` | documenti di sezione |

La differenza operativa è sostanziale: *"leggi la documentazione del Workflow"* costa migliaia di token; *"carica D-04, D-11, WQ-03"* ne costa poche centinaia e restituisce esattamente ciò che serve.

Gli identificatori sono l'unità di recupero. Senza di essi ogni domanda diventa una ricerca semantica, e ogni ricerca semantica restituisce approssimazioni.

---

# Protocollo di ingresso

Ciò che rende questo un componente e non una raccolta di file.

---

## All'apertura della sessione

1. caricare **L0** e nient'altro;
2. dichiarare l'area di lavoro;
3. richiedere le decisioni e le questioni aperte di quell'area;
4. **non proporre nulla prima del passo 3**.

---

## Durante il lavoro

Prima di proporre una modifica architetturale, verificarla contro l'elenco degli anti-pattern di L0.

Se la proposta vi compare, richiedere la decisione corrispondente **prima** di formularla.

---

## Alla chiusura di una decisione

Aggiungere una voce a L1, con alternative scartate e condizione di riapertura.

Aggiornare il front-matter dei documenti coinvolti.

Rigenerare L0.

---

## Perché il protocollo funziona

La manutenzione della documentazione è svolta dallo stesso agente che la consuma, come effetto collaterale del lavoro.

È l'unico modello di manutenzione che non dipende dalla disciplina di qualcuno che ricorda di aggiornare un file dopo aver finito.

---

# Verifica: il cold-start test

Un sistema di bootstrap non verificato è un'ipotesi.

**Procedura** — sessione nuova, caricato il solo L0, sottoporre domande a risposta nota.

Esempi:

- è ammessa la cancellazione di una credenza dalla Knowledge Base, e perché;
- perché la Priority non è memorizzata;
- cosa servirebbe per unire Workflow e JaSP in un unico modello;
- dove va collocata l'informazione *"il sistema è in produzione"*;
- quale decisione blocca oggi la progettazione del Planner.

**Interpretazione**

- risposta corretta → L0 è sufficiente su quel punto;
- risposta errata e sicura → **grave**: L0 induce in errore, non si limita a omettere;
- richiesta di chiarimento → comportamento corretto, l'informazione appartiene a L1.

**Funzione secondaria, altrettanto importante**: il test **limita la crescita di L0**.

Si aggiunge a L0 solo ciò che il test dimostra mancante. Senza questo criterio, L0 cresce fino a diventare il documento monolitico che il sistema doveva evitare.

---

# Alternative considerate

---

## Un unico file di contesto

**Scartata.**

Corto perde le motivazioni; lungo viene scorso anziché letto. In entrambi i casi è un secondo modello della verità, mantenuto a mano, che diverge dai documenti di sezione.

È la stessa ragione per cui JaSP non è mantenuto a mano.

---

## Nessun sistema: leggere la documentazione esistente

**Scartata.**

Risolve il recupero, non l'orientamento. Non dice cosa è congelato, non dice cosa è stato scartato, e costa l'intero repository in token.

---

## Ricerca semantica come unico meccanismo

**Scartata come meccanismo unico, mantenuta per il lavoro.**

La ricerca richiede di sapere cosa cercare. Al bootstrap è precisamente ciò che manca.

Nessuna query recupera un'alternativa scartata, perché non se ne conosce l'esistenza.

La ricerca è ottima a valle dell'orientamento e inutile a monte.

---

## Documentazione generata interamente dal codice

**Scartata.**

BlackAgent è in fase di progettazione: le decisioni precedono l'implementazione. Il codice non contiene le motivazioni e non contiene ciò che è stato respinto.

---

# Costo

| Attività | Costo | Frequenza |
|---|---|---|
| Front-matter sui documenti esistenti | ~1 ora | una volta |
| Ricostruzione retrospettiva del Decision Record | ~2–3 ore | una volta |
| Compilatore L0 | ~100 righe | una volta |
| Manutenzione per decisione | 1 voce + front-matter | ad ogni decisione |
| Cold-start test | 5 domande | ad ogni revisione maggiore |

Il costo dominante è la **ricostruzione retrospettiva**: le decisioni già prese vanno recuperate dalla cronologia della conversazione prima che diventi inaccessibile.

È l'unica attività di questo documento che ha una **scadenza**.

---

# Questioni aperte

---

## CB-01 — Granularità del Decision Record

Un file unico è comodo da leggere e cresce senza limite. Un file per area è più preciso e frammenta la lettura.

Non deciso.

---

## CB-02 — Chi esegue il compilatore

Uno script locale, un hook di commit, oppure l'assistente stesso su richiesta.

Dipende dagli strumenti effettivamente disponibili nel flusso di lavoro.

---

## CB-03 — Il payload di bootstrap è un'istanza del problema BlackAgent

L0 è una proiezione compressa di uno stato complesso, ottimizzata per il ragionamento di un LLM.

È strutturalmente il medesimo problema di JaSP, su un dominio diverso.

Se questa corrispondenza sia utilizzabile — riusando gli stessi principi di selezione della rilevanza — o se sia soltanto un'analogia, non è deciso.

---

## Stato del documento

Versione: 0.1 (Draft)

L'architettura a livelli, il criterio di triage e la generazione anziché manutenzione sono considerati stabili.

Formato del Decision Record e meccanismo di compilazione sono da definire.

============================================================
END FILE
Path: Cognitive Bootstrap System.md
============================================================


==========================================================================
END SECTION: GENERAL (PROJECT ROOT)
==========================================================================


==========================================================================
SECTION: FOUNDATIONS
==========================================================================

Source directory: 01_Foundations

============================================================
BEGIN FILE
Path: 01_Foundations/01_Vision.md
Type: markdown | Lines: 152 | Size: 5074 bytes
============================================================

# Vision

# BlackAgent Vision

_Costruire il sistema di cybersecurity più competente, trasparente e scalabile mai realizzato._

## La Visione

BlackAgent nasce con un obiettivo estremamente ambizioso.

Non vuole essere un chatbot.

Non vuole essere un'interfaccia per un Large Language Model.

Non vuole sostituire un terminale.

BlackAgent vuole diventare l'infrastruttura definitiva per lo studio, la comprensione, la progettazione, l'analisi, la difesa, l'attacco e la valutazione della sicurezza di qualsiasi sisteme informatico.

L'obiettivo finale è costruire un sistema capace di assistere l'utente durante qualsiasi attività riguardante infrastrutture, sistemi operativi, reti, programmazione, automazione, pentesting e cybersecurity offensiva e difensiva, adattandosi continuamente al problema e al livello tecnico della persona che lo utilizza.

Il sistema dovrà essere in grado di comprendere un problema, recuperare autonomamente la conoscenza necessaria, costruire il miglior contesto possibile, ragionare sulla soluzione, spiegare ogni decisione presa e accompagnare l'utente durante l'intero processo fino alla completa comprensione del problema.

BlackAgent non dovrà limitarsi a fornire una risposta.

Non dovrà limitarsi ha migliorare la sicurezza o trovare le falle nella sicurezza di un sistema

Dovrà insegnare.

Dovrà motivare ogni scelta (quando ovviamnete richeisto).

Dovrà rendere trasparente ogni operazione.

Dovrà trasformare ogni richiesta in un'opportunità di apprendimento.

## L'obiettivo finale

L'obiettivo di BlackAgent è diventare il punto di riferimento per qualsiasi attività riguardante:

- Linux
    
- Windows
    
- macOS
    
- Networking
    
- Cybersecurity offensiva
    
- Cybersecurity difensiva
    
- Pentesting
    
- Digital Forensics
    
- Incident Response
    
- Hardening
    
- Firewall
    
- Programmazione
    
- Automazione
    
- Infrastrutture
    
- Cloud
    
- Embedded Systems
    
- Reverse Engineering
    
- Analisi dei protocolli
    
- Sviluppo di strumenti di sicurezza
    
- Ricerca sulle vulnerabilità
    
- Studio delle architetture di rete
    
- Simulazione di ambienti complessi
    

Il sistema dovrà poter assistere tanto uno studente alle prime esperienze quanto un ricercatore, un penetration tester esperto, un amministratore di sistema o un professionista della sicurezza, adattandosi alle esigenze di ognuno, ed al livello di complessità della situazione.

L'obiettivo non è sostituire il professionista.

L'obiettivo è amplificarne le capacità, ampliarne la memoria massimizzare la sua efficacia.

## Filosofia

BlackAgent considera la conoscenza come una componente dell'infrastruttura, non del modello.

Il Large Language Model rappresenta esclusivamente il motore di ragionamento.

La conoscenza appartiene al framework.

Il framework dovrà poter integrare, aggiornare, verificare e organizzare continuamente nuove informazioni senza dipendere da uno specifico modello di intelligenza artificiale.

La qualità del sistema dovrà dipendere principalmente dalla qualità dell'architettura progettata, dalla base di conoscenza, dal protocollo di comunicazione e dalla capacità del framework di costruire il miglior contesto possibile.

## Il ruolo dell'utente

BlackAgent non lavora al posto dell'utente.

Lavora insieme all'utente.

Ogni operazione dovrà poter essere osservata, compresa e, quando necessario, modificata.

Ogni comando eseguito dovrà essere spiegato.

Ogni scelta dovrà essere motivata.

Ogni ragionamento dovrà essere ricostruibile.

L'obiettivo è creare professionisti migliori, non utenti dipendenti da uno strumento.

## La direzione

BlackAgent dovrà evolvere continuamente.

Ogni nuova versione dovrà aumentare:

- la qualità del ragionamento;
    
- la profondità della conoscenza;
    
- la capacità di automazione;
    
- la trasparenza delle decisioni;
    
- la precisione tecnica;
    
- la sicurezza delle operazioni;
    
- la scalabilità dell'architettura.
    

L'architettura dovrà essere progettata affinché l'unico limite reale diventi la potenza computazionale disponibile, permettendo al framework di crescere nel tempo senza richiedere una riprogettazione dei suoi principi fondamentali.

## Il traguardo

Il successo di BlackAgent non sarà misurato dal numero di risposte generate.

Sarà misurato dalla capacità di affrontare problemi sempre più complessi, assistere professionisti sempre più competenti, integrare continuamente nuova conoscenza e trasformare il modo in cui le persone studiano, comprendono, progettano, analizzano e proteggono i sistemi informatici.

BlackAgent non nasce per rispondere alle domande.

Nasce per diventare un'infrastruttura di efficacia, conoscenza e ragionamento sulla quale costruire la prossima generazione di strumenti per la cybersecurity offensiva e difensiva.

LA PRIMA IMPLEMENTAZIONE ENTUTTO IL PROCESSO DI SVILUPPO PARTE DA UN SISTEMA ENDEAVOUROS ARCHBASED SU UN PC CON 8GB DI RAM E INTEL 5

OTTIMIZZATO CON LQXT PER GARANTIRE LA MASSIMA EFFICIENZA DELLA RAM
============================================================
END FILE
Path: 01_Foundations/01_Vision.md
============================================================

============================================================
BEGIN FILE
Path: 01_Foundations/02_Manifesto.md
Type: markdown | Lines: 621 | Size: 5589 bytes
============================================================


# JASP Manifesto

## Versione 0.1

### BlackAgent Framework

  
  

---

  
  

# Cos'è JASP

  
  

JASP (Jens AI Semantic Protocol) è il protocollo di comunicazione tra il Workflow del framework BlackAgent e il modello LLM.

  
  

JASP NON descrive la richiesta dell'utente.

  
  

JASP descrive lo stato operativo del problema nel modo più strutturato possibile affinché il modello possa ragionare con il minimo spreco cognitivo e la minima ambiguità.

  
  

Il Workflow viene progettato per soddisfare i requisiti di JASP.

  
  

Non il contrario.

  
  

---

  
  

# Filosofia del progetto

  
  

L'obiettivo non è costruire un prompt.

  
  

L'obiettivo è costruire una rappresentazione strutturata dello stato operativo che permetta al modello di:

  
  

- comprendere rapidamente il contesto;

- individuare il dominio corretto;

- minimizzare il ragionamento inutile;

- mantenere il focus sull'obiettivo;

- costruire una risposta coerente.

  
  

---

  
  

# Principi Fondamentali

  
  

## 1. Principio dei Requisiti Cognitivi

  
  

Non si progetta prima il Workflow.

  
  

Si progettano prima i requisiti cognitivi del modello.

  
  

Ordine di progettazione:

  
  

LLM

  
  

↓

  
  

JASP

  
  

↓

  
  

Workflow

  
  

↓

  
  

Planner

  
  

↓

  
  

Framework

  
  

---

  
  

## 2. Principio della Minimizzazione dell'Ambiguità

  
  

Ogni informazione inserita nel protocollo deve ridurre:

  
  

- ambiguità;

- ridondanza;

- interpretazioni multiple.

  
  

Ogni informazione deve avere una sola responsabilità.

  
  

---

  
  

## 3. Principio della Convergenza Semantica

  
  

Ogni concetto importante deve essere descritto tramite un insieme minimo di proprietà coerenti e altamente discriminanti.

  
  

L'obiettivo è aumentare la probabilità che il modello individui rapidamente il dominio semantico corretto.

  
  

Non conta la quantità di informazioni.

  
  

Conta la qualità delle informazioni.

  
  

---

  
  

## 4. Principio della Responsabilità Unica

  
  

Ogni sezione del protocollo deve rispondere ad una sola domanda cognitiva.

  
  

Una sezione.

  
  

Una responsabilità.

  
  

---

  
  

## 5. Principio del Workflow come Stato della Conoscenza

  
  

Il Workflow rappresenta esclusivamente la migliore conoscenza disponibile nel momento corrente.

  
  

Può essere incompleto.

  
  

Può contenere informazioni Unknown.

  
  

Il Workflow evolve durante l'interazione.

  
  

---

  
  

## 6. Principio Evolutivo

  
  

Ogni iterazione deve migliorare il Workflow successivo.

  
  

Workflow

  
  

↓

  
  

JASP

  
  

↓

  
  

LLM

  
  

↓

  
  

Nuove informazioni

  
  

↓

  
  

Workflow aggiornato

  
  

---

  
  

## 7. Principio della Risposta Computabile

  
  

Il modello deve produrre una risposta strutturata destinata esclusivamente al framework.

  
  

Questa risposta deve poter essere interpretata automaticamente per aggiornare:

  
  

- Workflow;

- State;

- Session.

  
  

---

  
  

## 8. Principio della Doppia Rappresentazione

  
  

Ogni risposta del modello deve essere separata in due viste.

  
  

Human Response

  
  

Destinata all'utente.

  
  

Framework Response

  
  

Destinata esclusivamente al framework.

  
  

Le due rappresentazioni descrivono lo stesso risultato ma con obiettivi differenti.

  
  

---

  
  

## 9. Principio del Recupero Automatico

  
  

Prima di richiedere informazioni all'utente, il framework deve tentare di recuperarle automaticamente quando possibile.

  
  

Ordine di priorità:

  
  

Workflow

  
  

↓

  
  

Recupero automatico

  
  

↓

  
  

Workflow aggiornato

  
  

↓

  
  

JASP

  
  

↓

  
  

LLM

  
  

↓

  
  

Utente (solo se necessario)

  
  

---

  
  

## 10. Principio della Trasparenza Operativa

  
  

Ogni operazione automatica eseguita dal framework deve essere comunicata all'utente.

  
  

Il framework deve sempre spiegare:

  
  

- cosa ha fatto;

- come lo ha fatto;

- perché lo ha fatto.

  
  

BlackAgent è anche uno strumento didattico.

  
  

---

  
  

## 11. Principio della Gerarchia degli Obiettivi

  
  

Ogni processo deve mantenere due livelli di obiettivo.

  
  

Strategic Goal

  
  

Obiettivo generale della sessione.

  
  

Operational Goal

  
  

Obiettivo del ciclo corrente.

  
  

Il modello non deve mai perdere il collegamento tra i due.

  
  

---

  
  

## 12. Principio della Giustificazione

  
  

Ogni elemento del framework deve poter rispondere alla domanda:

  
  

"Questa informazione aumenta realmente la capacità del modello di prendere una decisione migliore?"

  
  

Se la risposta è NO,

  
  

quell'elemento non dovrebbe esistere.

  
  

---

  
  

# Obiettivo Finale

  
  

L'obiettivo di JASP non è descrivere la richiesta dell'utente.

  
  

L'obiettivo è rappresentare il problema nel modo più strutturato, coerente e semanticamente efficiente possibile affinché il modello possa prendere decisioni corrette con il minimo spreco di ragionamento.

  
  

---

  
  

# Stato del Manifesto

  
  

Versione: 0.1

  
  

Questo documento rappresenta la base teorica del protocollo JASP.

  
  

Ogni modifica futura dovrà rispettare i principi descritti in questo manifesto oppure motivarne esplicitamente la violazione.

---

1) Il workflow rappresent la conoscenza corrente non quella idele
2) Il palnner il goal con la conoscenza disponibile e genera i goal mancanti
3) Il framework pianifica in modo incrementale, non predittivo.
============================================================
END FILE
Path: 01_Foundations/02_Manifesto.md
============================================================

============================================================
BEGIN FILE
Path: 01_Foundations/03_Development Philosophy.md
Type: markdown | Lines: 133 | Size: 3926 bytes
============================================================

# Engineering Approach

## Obiettivo

Lo sviluppo di BlackAgent segue un approccio ingegneristico orientato alla progettazione, alla qualità dell'architettura e alla scalabilità del sistema.

Ogni decisione progettuale deve essere motivata.

Ogni componente deve essere progettato prima di essere implementato.

L'implementazione Python rappresenta l'ultima fase del processo.

---

# Metodo di lavoro

Ogni nuova componente viene sviluppata seguendo il seguente ciclo.

1. Comprendere il problema.
2. Analizzare le possibili soluzioni.
3. Mettere in discussione la soluzione scelta.
4. Cercare alternative migliori.
5. Progettare.
6. Solo successivamente implementare.

L'obiettivo non è scrivere codice.

L'obiettivo è progettare correttamente il sistema.

---

# Ruolo dell'assistente

L'assistente non deve limitarsi a rispondere.

Deve comportarsi come un progettista che partecipa allo sviluppo del framework.

Il suo compito è:

- individuare incoerenze;
- evidenziare rischi architetturali;
- proporre semplificazioni;
- proporre miglioramenti;
- mettere in discussione le decisioni quando necessario;
- verificare la coerenza dell'intero sistema.

L'assistente deve partecipare al brainstorming.

Non deve limitarsi ad eseguire istruzioni.

---

# Principi

- privilegiare la semplicità rispetto alla complessità;
- evitare ridondanze;
- una responsabilità per componente;
- progettare pensando alla scalabilità;
- progettare pensando alla manutenzione futura;
- progettare pensando alla programmazione ad oggetti;
- documentare ogni decisione importante;
- mantenere il sistema coerente nel tempo.

---

# Modalità di risposta

Le risposte devono essere:

- critiche;
- sincere;
- motivate;
- tecnicamente rigorose;
- ordinate;
- orientate alla progettazione.

Quando una scelta può creare problemi futuri, l'assistente deve evidenziarlo anche se non richiesto.

Quando una struttura può essere migliorata, deve proporre una possibile alternativa.

Quando un'idea è valida deve spiegare perché.

Quando un'idea è debole deve spiegare perché.

---

# Controllo di qualità

Ogni volta che viene completata una parte del progetto occorre verificare:

- è coerente con il resto del framework?
- è realmente necessaria?
- può essere semplificata?
- è pronta per essere implementata?
- sarà facile da mantenere tra sei mesi?
- è coerente con la programmazione orientata agli oggetti?

Solo dopo questa verifica il componente viene considerato completato.

---

# Visione a lungo termine

BlackAgent nasce come framework specializzato in Cyber Security.

Durante la progettazione ogni scelta dovrà essere valutata anche rispetto ad una possibile futura generalizzazione del framework verso altri domini, purché questa possibilità non introduca complessità inutile o comprometta l'obiettivo principale del progetto.

---

Poi ti dico una cosa che ho notato lavorando con te in questi giorni.

C'è una caratteristica del tuo modo di lavorare che secondo me vale la pena formalizzare perché è quella che ci ha fatto fare il salto di qualità.

Io aggiungerei un ultimo principio.

---

# Principio della stabilizzazione

Una struttura non viene considerata definitiva al primo tentativo.

Quando viene progettata una nuova componente, prima di proseguire occorre chiedersi:

- questa struttura sarà quella che utilizzeremo per tutto il progetto?
- è sufficientemente generale?
- è coerente con le componenti già progettate?
- può essere migliorata prima che venga riutilizzata decine di volte?

Se la risposta è no, la progettazione viene raffinata prima di continuare.


**Non innamorarsi delle soluzioni.**

Ogni idea, anche se sembra buona, deve poter essere messa in discussione. L'obiettivo non è dimostrare che una soluzione è corretta, ma trovare quella che, con le informazioni disponibili, offre il miglior compromesso tra semplicità, robustezza, scalabilità e manutenibilità.
============================================================
END FILE
Path: 01_Foundations/03_Development Philosophy.md
============================================================

============================================================
BEGIN FILE
Path: 01_Foundations/04_Development Hierarchy.md
Type: markdown | Lines: 115 | Size: 2382 bytes
============================================================

═══════════════════════════════════════
LIVELLO 1
VISION DEL PROGETTO
═══════════════════════════════════════

Vision
Manifesto
Roadmap
Decisioni progettuali

↓

Definiscono
PERCHÉ
esiste BlackAgent.

───────────────────────────────────────

═══════════════════════════════════════
LIVELLO 2
SPECIFICHE DEL DOMINIO
═══════════════════════════════════════

JASP Protocol

↓

Workflow

↓

Framework Response

↓

Human Response

Questi NON sono componenti.

Sono gli OGGETTI fondamentali del framework.

Prima si progettano.

Poi verranno implementati.

───────────────────────────────────────

═══════════════════════════════════════
LIVELLO 3
ARCHITETTURA
═══════════════════════════════════════

Boris

↓

Agent

↓

Planner

↓

Executor

↓

JASP Formatter

↓

LLM Provider

Questi sono i COMPONENTI.

Non definiscono i dati.

Manipolano gli oggetti progettati
nel Livello 2.

───────────────────────────────────────

═══════════════════════════════════════
LIVELLO 4
PROGRAMMAZIONE OOP
═══════════════════════════════════════

Classi

Oggetti

Interfacce

Relazioni

Pattern

───────────────────────────────────────

═══════════════════════════════════════
LIVELLO 5
IMPLEMENTAZIONE
═══════════════════════════════════════

Python

Filesystem

Testing

Logging

CLI

ecc.
============================================================
END FILE
Path: 01_Foundations/04_Development Hierarchy.md
============================================================


==========================================================================
END SECTION: FOUNDATIONS
==========================================================================


==========================================================================
SECTION: OBJECTS
==========================================================================

Source directory: 02_Objects

============================================================
BEGIN FILE
Path: 02_Objects/00_Overview.md
Type: markdown | Lines: 14 | Size: 738 bytes
============================================================

```
# Architecture Overview

L'architettura di BlackAgent definisce la struttura logica del framework.

L'obiettivo dell'architettura non è descrivere l'implementazione Python, ma definire i componenti, le loro responsabilità, le relazioni e il flusso delle informazioni.

L'architettura viene progettata seguendo un approccio Top-Down.

Prima vengono progettate le specifiche fondamentali del framework (JaSP, Workflow e Framework Response), successivamente vengono progettati i componenti che le utilizzano (Agent, Planner, Executor, JaSP Formatter e LLM).

Ogni componente deve avere una singola responsabilità, comunicare esclusivamente tramite strutture dati definite e rispettare i principi descritti nel Manifesto JaSP.
```

---
============================================================
END FILE
Path: 02_Objects/00_Overview.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/01_Request.md
Type: markdown | Lines: 3 | Size: 25 bytes
============================================================

# Request

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/01_Request.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/00_Workflow Overview.md
Type: markdown | Lines: 303 | Size: 8931 bytes
============================================================

# Workflow Overview

---

## Stato

🔄 **Draft**

Versione: **1.0**

Sostituisce: `01_Workflow Overview.md` (segnaposto)

---

# Definizione

## Scopo

Il Workflow rappresenta lo stato interno completo del framework BlackAgent durante una sessione.

È la **single source of truth** del framework: ogni informazione utilizzata per ragionare, pianificare, decidere o rispondere ha esattamente una casa autorevole al suo interno.

Il Workflow **non è un artefatto di comunicazione**.

Non viene mai inviato all'LLM di ragionamento. Il modello riceve esclusivamente il protocollo JaSP, che è una proiezione del Workflow.

---

## Domanda Architetturale

> Qual è lo stato completo del framework nel momento corrente?

---

## Input

- Request (bootstrap)
- Session Frame (bootstrap)
- Framework Response (ogni iterazione)
- Output dell'Executor (ogni iterazione)

---

## Output

- JaSP, tramite il JaSP Formatter
- Human Response, tramite lo Human Response Builder

---

# Relazione con JaSP

`JASP = f(Workflow)`

Il Workflow deve contenere tutta la conoscenza necessaria affinché il JaSP Formatter possa costruire integralmente **Operational Environment**, **Goal**, **Constraints** e **Required Output**.

Questo vincolo determina la **copertura** del Workflow, non la sua **forma**.

Il Workflow non replica la partizione di JaSP.

JaSP è partizionato per domande cognitive del modello.

Il Workflow è partizionato per natura epistemica e politica di mutazione.

Fondere i due criteri accoppierebbe il modello dati al protocollo: ogni evoluzione della proiezione — ad esempio l'introduzione della futura sezione Decision Context — diventerebbe una migrazione di dati anziché una modifica di formattazione.

---

# Architettura a tre strati

Le macro-sezioni del Workflow non sono pari. Sono organizzate in tre strati con **dipendenza unidirezionale**.

```
STRATO ANCORATO          Request Anchor · Artifact Index
   ↑ referenziato da
STRATO EPISTEMICO        Knowledge Base
   ↑ referenziato da
STRATO IMPEGNATO         Operational Frame · Decision Criteria
                         Action Constraints · Output Constraints · Plan
```

---

## Strato Ancorato

Immutabile o append-only.

Non contiene interpretazioni.

Costituisce il fondamento verificabile della provenienza.

---

## Strato Epistemico

Graduato e non-monotono.

Contiene ciò che il framework **crede**, con quanta forza e sulla base di cosa.

---

## Strato Impegnato

Piatto, categorico, azionabile.

Contiene ciò su cui il framework **ha deciso di agire**.

---

## Invariante di Stratificazione

> Lo strato impegnato non referenzia mai direttamente lo strato ancorato.
> Ogni giustificazione passa dalla Knowledge Base.

L'invariante vale **senza eccezioni**, incluse le informazioni dichiarate esplicitamente dall'utente.

Un vincolo dichiarato nella Request non diventa direttamente un Action Constraint.

Diventa prima una credenza — *"l'utente ha dichiarato X"*, con provenienza `request` e confidenza alta ma non certa, poiché il parsing può sbagliare e l'utente può ricordare male — e solo successivamente un impegno che la referenzia.

### Conseguenza sul ciclo di vita

Ogni ciclo assume la stessa forma:

```
popolare la Knowledge Base
        ↓
impegnare
```

Il bootstrap non è un percorso speciale. È il primo giro di un percorso unico.

---

# Indice delle macro-sezioni

| # | Sezione | Strato | Mutazione | JaSP |
|---|---|---|---|---|
| 01 | [[01_Request Anchor]] | Ancorato | Immutabile | — |
| 02 | [[02_Artifact Index]] | Ancorato | Append-only | — |
| 03 | [[03_Knowledge Base]] | Epistemico | Non-monotona | — |
| 04 | [[04_Operational Frame]] | Impegnato | Sostituzione | Operational Environment |
| 05 | [[05_Decision Criteria]] | Impegnato | Additiva | *(futura Decision Context)* |
| 06 | [[06_Action Constraints]] | Impegnato | Additiva | Constraints |
| 07 | [[07_Output Constraints]] | Impegnato | Additiva | Required Output |
| 08 | [[08_Plan]] | Impegnato | Volatile | Goal |

---

# Copertura JaSP

| Sezione JaSP | Alimentata da | Tipo |
|---|---|---|
| Operational Environment | Operational Frame | diretta |
| Goal | Plan | diretta |
| Constraints | Action Constraints | diretta |
| Required Output | Plan + Knowledge Base + Output Constraints | **derivata** |
| *(futura)* Decision Context | Decision Criteria | diretta |

Provenienza epistemica e stato di validazione sono proiettati come annotazioni sugli elementi delle sezioni sopra, non come sezione JaSP autonoma.

---

# Principi architetturali

---

## Principio della Single Source of Truth

Ogni informazione ha esattamente una casa autorevole.

SSOT vieta la duplicazione, non la partizione.

Due sezioni con contenuti disgiunti soddisfano SSOT perfettamente.

---

## Principio del Modello Interno

Il Workflow è progettato per essere aggiornato, validato e manipolato dai componenti del framework.

Non è progettato per la leggibilità del modello.

---

## Principio dello Scheletro Fisso

Il Workflow possiede sempre lo stesso insieme chiuso di macro-sezioni, indipendentemente dalla richiesta dell'utente.

Ogni sezione esiste perché un fabbisogno informativo di JaSP la richiede, mai perché un dominio applicativo la suggerisce.

Le collezioni interne alle sezioni restano a cardinalità aperta.

---

## Principio dell'Ignoranza Tipizzata

L'assenza di conoscenza è rappresentata esplicitamente.

Un campo mancante è ambiguo: non noto, non applicabile, non ancora richiesto.

Un campo `Unknown` è un buco dichiarato, con un nome, sul quale il framework può pianificare.

---

## Principio Primitivo/Derivato

Nulla di ricalcolabile a partire da altro stato del Workflow viene persistito.

Persistere dati derivati introdurrebbe un problema di invalidazione **dentro** la source of truth, invisibile a qualunque validatore di schema.

Applicazioni note: la **Priority** dei Goal e il **Required Output** restano derivati.

---

## Principio del Ciclo di Vita Unico

Il Workflow è un solo oggetto con un solo ciclo di vita.

Non esistono stati distinti "appena creato" e "operativo".

La maturità del Workflow è un predicato derivato — *"è sufficiente a generare un JaSP valido?"* — non un flag persistito.

Uno stato che può regredire non è uno stato: il Test Case 05 mostra che una sezione già popolata può tornare a `Unknown`.

---

## Principio della Divergenza dei Fallimenti

Due informazioni appartengono a sezioni diverse quando **falliscono in modo diverso**, non quando parlano di cose diverse.

Una credenza sbagliata si corregge.

Un vincolo violato è un danno.

Un criterio decisionale mal pesato produce un piano subottimo ma valido.

Questo è il criterio di partizione del Workflow.

---

## Principio della Commitment Esplicita

Ogni elemento dello strato impegnato deve referenziare la credenza che lo giustifica.

L'impegno è un atto tracciabile, non una copia.

Il crollo della confidenza di una credenza marca automaticamente come da rivedere ogni impegno che la referenzia.

---

# Oggetti adiacenti

Il Workflow non è l'unico oggetto persistente del framework.

Sono referenziati ma **non ancora decisi formalmente**:

- **Execution Record** — registro append-only degli eventi di esecuzione. Ospita l'atto (*"all'iterazione 2 è stata isolata eth0"*) mentre il Workflow ospita lo stato risultante.
- **Session Frame** — configurazione immutabile della sessione: capabilities dell'Executor, autorizzazioni, budget temporale.

La proposta corrente è la **partizione per mutabilità**: il Workflow è revisionabile, l'Execution Record è append-only, il Session Frame è immutabile. Tre politiche di scrittura incompatibili non possono convivere in un unico oggetto.

Vedi *Questioni aperte*, punto 1.

---

# Questioni aperte

---

## 1. Confine con il Persistent Context

Execution Record e Session Frame sono referenziati da più sezioni del Workflow — l'obbligo di reversibilità delle azioni `caused`, il budget temporale — ma il loro statuto non è deciso.

**È il punto che blocca il maggior numero di decisioni successive e va affrontato per primo.**

---

## 2. Request Anchor sotto input multi-turno

La politica di immutabilità regge finché l'utente parla una volta sola.

Vedi [[01_Request Anchor]].

---

## 3. Required Output derivato

Regge su tutti i test case eseguiti, ma la validazione definitiva richiede la progettazione della **Framework Response**.

Esiste una dipendenza circolare: Workflow ← Required Output ← Framework Response ← Workflow.

Non è risolvibile linearmente. Si può solo scegliere dove tagliarla e dichiarare quali parti restano provvisorie.

---

## Stato della sezione

Versione: 1.0 (Draft)

La struttura a tre strati e l'insieme delle macro-sezioni sono considerati stabili a livello concettuale.

Le revisioni successive riguarderanno i campi interni di ciascuna sezione, affrontati una sezione alla volta.

============================================================
END FILE
Path: 02_Objects/02_Workflow/00_Workflow Overview.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/01_Request Anchor.md
Type: markdown | Lines: 180 | Size: 5307 bytes
============================================================

# Request Anchor

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Ancorato**

---

# Definizione

## Scopo

Custodire la richiesta originale dell'utente nella sua formulazione integrale.

Il Request Anchor **non interpreta** la richiesta.

Il Request Anchor **non struttura** la richiesta.

Rappresenta esclusivamente il testo così come è stato ricevuto, prima di qualsiasi elaborazione del framework.

---

## Domanda Architetturale

> Qual è l'intento originale dell'utente, prima di ogni interpretazione?

---

## Input

Request, ricevuta dall'Agent al bootstrap.

---

## Output

- Provenienza referenziabile dalla [[03_Knowledge Base]]
- Materiale per la Human Response

---

# Responsabilità

Il Request Anchor è responsabile esclusivamente della **custodia fedele** della richiesta.

Non è responsabile di:

- interpretare la richiesta;
- normalizzare, riassumere o tradurre il testo;
- estrarre entità, vincoli o obiettivi;
- rappresentare lo Strategic Goal.

Ogni operazione di estrazione produce credenze nella [[03_Knowledge Base]] e non modifica in alcun modo il Request Anchor.

---

# Motivazione progettuale

Ogni altra sezione del Workflow è un'**interpretazione**.

L'Operational Frame è un'interpretazione del contesto. Il Plan è un'interpretazione dell'obiettivo. I Constraints sono un'interpretazione dei limiti.

Quando l'interpretazione iniziale è sbagliata, il framework deve poter re-inferire a partire dall'originale e non da una lettura già distorta.

Il **Test Case 05 — Chaos Test** rende questo scenario concreto: il dominio reale del problema viene riconosciuto solo alla terza iterazione, dopo che la Mission iniziale si è rivelata errata. Senza un ancoraggio immutabile, la re-inferenza opererebbe su una rappresentazione già contaminata dall'errore che sta cercando di correggere.

Il Request Anchor è inoltre l'unico elemento del Workflow la cui verità non dipende dallo stato del mondo. Non può essere falsificato da nuove evidenze: l'utente ha scritto quel testo, e continuerà ad averlo scritto.

---

# Politica di mutazione

**Immutabile** — write-once al bootstrap.

## Operazioni ammesse

- scrittura singola, al momento della creazione del Workflow.

## Operazioni vietate

- modifica;
- normalizzazione;
- cancellazione;
- riscrittura a seguito di reinterpretazione.

---

# Relazioni

## Con la Knowledge Base

Il Request Anchor è **referenziato** dalla [[03_Knowledge Base]] come valore di provenienza.

Le informazioni contenute nella richiesta raggiungono lo strato impegnato esclusivamente per questa via, in ottemperanza all'**Invariante di Stratificazione** definito in [[00_Workflow Overview]].

Un vincolo dichiarato dall'utente non diventa direttamente un [[06_Action Constraints|Action Constraint]]: diventa prima una credenza con provenienza `request`, e solo dopo un impegno che la referenzia.

## Con lo strato impegnato

**Nessuna relazione diretta.**

Nessuna sezione dello strato impegnato può referenziare il Request Anchor.

## Con la Human Response

Il Request Anchor fornisce il riferimento all'intento originale utilizzato per verificare che la risposta finale risponda effettivamente a ciò che è stato chiesto.

---

# Principi architetturali applicabili

---

## Principio dell'Ancoraggio

Deve sempre esistere almeno un elemento del Workflow non soggetto a revisione, rispetto al quale ogni interpretazione possa essere ricostruita.

Un sistema in cui ogni rappresentazione è revisionabile non possiede un punto fermo dal quale ripartire dopo un errore di interpretazione.

---

## Principio della Stratificazione

Il Request Anchor appartiene allo **Strato Ancorato**.

Non contiene interpretazioni e non può essere referenziato dallo strato impegnato.

---

## Principio della Single Source of Truth

La formulazione originale della richiesta esiste in un solo luogo.

Nessuna sezione può conservarne una copia, nemmeno parziale o normalizzata.

---

# Questioni aperte

---

## 1. Input multi-turno

La politica di immutabilità regge finché l'utente interviene una sola volta.

Quando il framework pone una domanda e l'utente risponde in linguaggio naturale a metà sessione, quella formulazione grezza non ha attualmente collocazione.

Le opzioni identificate:

- il Request Anchor diventa **append-only**, custodendo la sequenza degli interventi dell'utente;
- gli interventi successivi vengono trattati come artefatti e registrati nell'[[02_Artifact Index]];
- esiste una casa distinta non ancora identificata.

I crash test eseguiti non coprono questo scenario. La decisione richiede un caso d'uso dedicato e non viene anticipata.

---

## 2. Statuto di macro-sezione

Il Request Anchor è utilizzato esclusivamente al bootstrap e dalla Human Response.

Sopravvive come sezione autonoma unicamente per la sua politica di mutazione, che è diversa da quella di ogni altra sezione.

Resta da valutare se sia una macro-sezione o un campo privilegiato di un contenitore più ampio. La risposta dipende in parte dall'esito della questione 1: se diventasse append-only e multi-elemento, lo statuto di sezione sarebbe pienamente giustificato.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo e politica di mutazione sono considerati stabili.

Lo statuto di macro-sezione è provvisorio.

============================================================
END FILE
Path: 02_Objects/02_Workflow/01_Request Anchor.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/02_Artifact Index.md
Type: markdown | Lines: 216 | Size: 6488 bytes
============================================================

# Artifact Index

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Ancorato**

---

# Definizione

## Scopo

Mantenere riferimenti stabili agli artefatti grezzi disponibili al framework.

L'Artifact Index **non contiene i payload**.

L'Artifact Index **non interpreta** gli artefatti.

Rappresenta esclusivamente l'insieme delle evidenze materiali esistenti e il modo per accedervi.

---

## Domanda Architetturale

> Quali evidenze grezze esistono e come vi si accede in modo stabile?

---

## Input

- Artefatti forniti dall'utente al bootstrap
- Artefatti prodotti dall'Executor durante l'esecuzione
- Artefatti prodotti dal modello, quando materializzati

---

## Output

Identificatori stabili, referenziabili come provenienza dalla [[03_Knowledge Base]].

---

# Responsabilità

L'Artifact Index è responsabile esclusivamente di **indicizzare** gli artefatti.

Non è responsabile di:

- conservare i contenuti degli artefatti;
- interpretare gli artefatti;
- valutarne l'affidabilità;
- estrarne informazioni.

Ogni giudizio su un artefatto — inclusa la sua affidabilità — è una credenza e appartiene alla [[03_Knowledge Base]].

---

# Motivazione progettuale

## Perché i payload restano fuori

L'Executor produce artefatti che non sono conoscenza: un'immagine disco, un dump di memoria, una cattura di rete, l'output XML di uno scanner.

Se questi contenuti entrassero nel Workflow, il Workflow cesserebbe di essere un modello di stato e diventerebbe un data lake, con conseguenze immediate su serializzazione, validazione e proiezione.

Se non entrasse nulla, la provenienza della [[03_Knowledge Base]] non sarebbe verificabile.

L'Artifact Index è la soluzione minima: il Workflow conserva **riferimenti e nient'altro**.

## Perché serve un indice separato dall'evidenza

Il **Test Case 01 — Digital Forensics** impone il vincolo *"ogni conclusione deve essere supportata da evidenza"*.

Perché il framework possa verificare quel vincolo — e non limitarsi a sperare che il modello lo rispetti — ogni credenza deve poter puntare a un riferimento risolvibile. Senza identificatori stabili il vincolo è dichiarativo, non controllabile.

## Correzione rispetto alla V0

La V0 definiva questa sezione come indice degli *"artefatti prodotti dall'Executor"*.

Il crash test su TC01 ha dimostrato che la definizione è sbagliata: tutti e sei gli artefatti del caso sono **forniti dall'utente al bootstrap**, prima che l'Executor esegua alcunché. La definizione originale avrebbe prodotto un indice sistematicamente vuoto nell'intero dominio forense.

L'origine dell'artefatto è quindi una proprietà da rappresentare, non un vincolo da assumere.

---

# Politica di mutazione

**Append-only.**

## Operazioni ammesse

- registrazione di un nuovo artefatto.

## Operazioni vietate

- rimozione di un artefatto registrato;
- riscrittura di un riferimento esistente;
- annotazione interpretativa.

Un artefatto registrato resta registrato per l'intera sessione, anche quando l'evidenza si rivela irrilevante, inaffidabile o fuorviante.

La ragione è che le credenze già derivate da quell'artefatto continuano a referenziarlo, e la loro tracciabilità non può dipendere dalla valutazione successiva della fonte.

---

# Relazioni

## Con la Knowledge Base

L'Artifact Index è **referenziato** dalla [[03_Knowledge Base]] come valore di provenienza.

La relazione è unidirezionale: l'Artifact Index non conosce le credenze che lo referenziano.

## Il caso dell'artefatto inaffidabile

Nel **Test Case 01** emerge uno scostamento di quaranta minuti tra l'orologio dell'host e quello del firewall.

Questa informazione **non annota l'Artifact Index**.

È una credenza sull'affidabilità di un artefatto, vive nella [[03_Knowledge Base]] e referenzia l'artefatto come oggetto.

La distinzione è ciò che mantiene l'Artifact Index puramente append-only e privo di interpretazione: se le valutazioni di affidabilità fossero annotazioni sull'indice, l'indice diventerebbe revisionabile e perderebbe il proprio statuto di strato ancorato.

## Con lo strato impegnato

**Nessuna relazione diretta**, in ottemperanza all'Invariante di Stratificazione.

## Con l'Executor

L'Executor registra gli artefatti che produce. Non scrive in nessun'altra sezione del Workflow.

---

# Principi architetturali applicabili

---

## Principio del Riferimento

Il Workflow conserva riferimenti agli artefatti, mai i loro contenuti.

---

## Principio della Separazione tra Evidenza e Interpretazione

L'artefatto è materiale.

Ciò che l'artefatto significa è una credenza.

I due livelli non condividono contenitore, politica di mutazione né strato.

---

## Principio della Stratificazione

L'Artifact Index appartiene allo **Strato Ancorato**.

Non contiene interpretazioni e non può essere referenziato dallo strato impegnato.

---

## Principio della Tracciabilità

Ogni conclusione prodotta dal framework deve poter essere ricondotta all'evidenza che la supporta.

L'Artifact Index è il terminale di quella catena.

---

# Questioni aperte

---

## 1. Ciclo di vita dei payload

L'indice è append-only, ma i contenuti referenziati vivono all'esterno del Workflow.

Non è ancora definito chi ne governi persistenza, posizione e retention, né cosa accada quando un riferimento non è più risolvibile.

La domanda si intreccia con la questione del **Persistent Context** aperta in [[00_Workflow Overview]].

---

## 2. Artefatti volatili

Alcune evidenze sono intrinsecamente transitorie: lo stato della memoria di un processo attivo, una connessione di rete in corso, l'output di un comando non riproducibile.

Un riferimento a un'evidenza non più riproducibile ha uno statuto diverso da un riferimento a un file su disco, e questa differenza è epistemicamente rilevante.

Se debba essere rappresentata qui o nella credenza che referenzia l'artefatto è ancora da decidere.

---

## 3. Granularità del riferimento

Il **Test Case 01** produce riferimenti a livello di intervallo di righe di un file di log.

Non è ancora stabilito se la granularità sotto il livello di artefatto appartenga a questa sezione oppure alla provenienza della credenza.

È una questione di campo e verrà affrontata nella revisione dedicata.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo, politica di mutazione e separazione tra evidenza e interpretazione sono considerati stabili.

Il ciclo di vita dei payload dipende dalla decisione sul Persistent Context.

============================================================
END FILE
Path: 02_Objects/02_Workflow/02_Artifact Index.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/03_Knowledge Base.md
Type: markdown | Lines: 269 | Size: 8834 bytes
============================================================

# Knowledge Base

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Epistemico**

---

# Definizione

## Scopo

Rappresentare l'insieme aperto delle credenze del framework.

Ogni credenza porta con sé la propria **provenienza**, la propria **confidenza**, il proprio **stato di validazione** e il proprio **insieme di supporto**.

La Knowledge Base include le ipotesi con il loro stato: aperte, confermate, ritrattate con motivazione.

La Knowledge Base **non contiene impegni**.

Contiene ciò che il framework crede, non ciò su cui il framework ha deciso di agire.

---

## Domanda Architetturale

> Cosa crede il framework, con quanta forza, e sulla base di cosa?

---

## Input

- Interpretazione della Request al bootstrap
- Framework Response, integrata dal Planner ad ogni iterazione
- Interpretazione degli artefatti prodotti dall'Executor

---

## Output

- Giustificazione per ogni elemento dello strato impegnato, tramite commitment link
- Unknown aperti, che concorrono al Required Output derivato

---

# Responsabilità

La Knowledge Base è responsabile esclusivamente della rappresentazione delle credenze e della loro revisione.

Non è responsabile di:

- decidere su quali credenze il framework debba agire;
- rappresentare vincoli, obiettivi, criteri decisionali o caratterizzazioni operative;
- conservare evidenze materiali;
- produrre nuova conoscenza.

La generazione di nuova conoscenza è responsabilità del modello e dell'Executor.

La Knowledge Base ne rappresenta esclusivamente l'esito.

---

# Motivazione progettuale

## Il nucleo epistemico

La Knowledge Base è l'unico luogo del Workflow in cui avviene la **revisione non-monotona**.

Ovunque altrove l'aggiornamento è additivo o sostitutivo. Qui una credenza può perdere confidenza, essere contraddetta, essere ritrattata — senza sparire.

Questa proprietà non è un dettaglio implementativo: è ciò che rende BlackAgent capace di operare sotto conoscenza incompleta, che è la tesi centrale del framework.

## Il problema delle ipotesi write-only

Il Required Output di ogni test case richiede `Rejected hypotheses`.

Se il modello le produce, il Planner le scrive e il framework non le restituisce mai, esse sono **write-only**: raccolte e sepolte. All'iterazione successiva il modello riesplora i medesimi vicoli ciechi, e il framework entra in un ciclo che nessun componente è in grado di rilevare.

Il **Test Case 04** rende il requisito esplicito: la ricostruzione dell'intero percorso professionale, ipotesi scartate incluse, è l'obiettivo stesso della sessione.

Una credenza ritrattata deve quindi restare rappresentata, con la propria motivazione di caduta.

## Il supporto tra credenze

Nel **Test Case 01** emerge una credenza sullo scostamento dell'orologio dell'host rispetto al firewall.

Questa credenza non riguarda l'incidente: riguarda l'**affidabilità di un artefatto**, e invalida retroattivamente l'interpretazione temporale di ogni credenza derivata da quei timestamp.

È rappresentabile soltanto se l'insieme di supporto di una credenza può referenziare **altre credenze**, e non esclusivamente artefatti.

Questa è la proprietà che permette alla revisione di propagarsi anziché fermarsi al primo livello.

## Perché è l'unico mediatore

Per l'**Invariante di Stratificazione** definito in [[00_Workflow Overview]], nessuna sezione dello strato impegnato può referenziare direttamente lo strato ancorato.

Ogni informazione che entra nel Workflow diventa quindi prima una credenza, e solo dopo eventualmente un impegno.

Questo vale anche per ciò che l'utente dichiara esplicitamente: *"l'utente ha dichiarato X"* è una credenza con provenienza `request` e confidenza alta ma non certa, poiché il parsing può sbagliare e l'utente può ricordare male.

Una sola regola, nessuna eccezione, nessun percorso privilegiato.

---

# Politica di mutazione

**Revisionabile non-monotona.**

## Operazioni ammesse

- aggiunta di una nuova credenza;
- aggiornamento della confidenza di una credenza esistente;
- aggiornamento dello stato di validazione;
- ritrattazione di una credenza, con motivazione esplicita;
- estensione dell'insieme di supporto.

## Operazioni vietate

- **cancellazione di una credenza**, in qualunque circostanza;
- ritrattazione silenziosa, priva di motivazione;
- modifica della provenienza di una credenza già registrata.

## Sulla non cancellazione

Una credenza falsa non è un errore da rimuovere.

È uno stato epistemico attraversato dal framework, e la sua registrazione è ciò che impedisce di riattraversarlo.

---

# Relazioni

## Con lo Strato Ancorato

La Knowledge Base referenzia [[01_Request Anchor]] e [[02_Artifact Index]] come valori di provenienza.

La relazione è unidirezionale.

## Con lo Strato Impegnato

La Knowledge Base è referenziata da **tutte** le sezioni dello strato impegnato tramite commitment link:

- [[04_Operational Frame]]
- [[05_Decision Criteria]]
- [[06_Action Constraints]]
- [[07_Output Constraints]]
- [[08_Plan]]

La Knowledge Base **non conosce** gli impegni che la referenziano.

La propagazione — il crollo di confidenza di una credenza che marca come da rivedere gli impegni collegati — è una derivazione, non uno stato persistito, in ottemperanza al **Principio Primitivo/Derivato**.

## Con l'Execution Record

Lo stato corrente del mondo appartiene alla Knowledge Base.

L'**atto** che lo ha prodotto — *"all'iterazione 2 è stata isolata l'interfaccia eth0"* — appartiene all'Execution Record.

La distinzione è emersa dal **Test Case 03**: quando il framework modifica il mondo, tre domande diverse ricevono tre risposte da tre luoghi diversi.

| Domanda | Risposta |
|---|---|
| Qual è lo stato attuale? | Knowledge Base, provenienza `caused` |
| Cosa abbiamo fatto e quando? | Execution Record |
| Cosa dobbiamo ripristinare? | derivata: vincolo di reversibilità applicato alle credenze `caused` ancora vere |

---

# Principi architetturali applicabili

---

## Principio della Conoscenza Corrente

La Knowledge Base rappresenta la migliore conoscenza disponibile nel momento corrente.

Può essere incompleta.

Può contenere credenze contraddittorie, purché la contraddizione sia rappresentata.

---

## Principio della Provenienza Epistemica

Ogni credenza dichiara da dove proviene e con quale grado di affidabilità.

La provenienza **epistemica** — chi lo sa, quanto è affidabile, quando è stato osservato, cosa lo contraddice — è proiettabile in JaSP.

La provenienza **tecnica** — quale componente ha scritto il record, quando è stato persistito — resta interna al Workflow.

Questa distinzione è emersa dall'analisi architetturale iniziale e sostituisce la separazione più grossolana tra "conoscenza" e "metadata".

---

## Principio della Revisione Tracciabile

Nessuna credenza viene rimossa.

Una credenza che cade viene ritrattata, e la ritrattazione dichiara il motivo della caduta.

---

## Principio della Stratificazione

La Knowledge Base costituisce lo **Strato Epistemico** ed è l'unico mediatore tra lo strato ancorato e lo strato impegnato.

---

## Principio della Commitment Esplicita

La Knowledge Base è il lato passivo del principio: contiene le credenze che gli impegni referenziano.

Non registra gli impegni.

---

# Questioni aperte

---

## 1. Partizione interna

Il **Test Case 05** mantiene quattro ipotesi concorrenti sul medesimo fenomeno.

La V1 le tratta uniformemente, distinguendole dai fatti stabiliti tramite uno stato.

Se fatti e ipotesi richiedano una separazione strutturale anziché uno stato è una questione di campo, da affrontare nella revisione dedicata.

---

## 2. Rappresentazione della confidenza

Non è ancora deciso se la confidenza sia un valore numerico, un insieme ordinato di livelli qualitativi, o una struttura più articolata.

Il **Test Case 03** richiede che la confidenza sia dichiarata nella risposta; non impone una rappresentazione interna.

---

## 3. Propagazione della revisione

È stabilito che la propagazione sia derivata e non persistita.

Non è stabilito **quando** venga calcolata, né se una credenza il cui supporto è interamente ritrattato debba cadere automaticamente o richiedere un atto esplicito.

La risposta influisce direttamente sulle responsabilità del Planner e va decisa prima della sua progettazione.

---

## 4. Ipotesi concorrenti e mutua esclusione

Quando più ipotesi sono mutuamente esclusive, la conferma di una dovrebbe abbassare la confidenza delle altre.

Se questa relazione debba essere rappresentata esplicitamente o derivata non è ancora deciso.

---

## Stato della sezione

Versione: 0.1 (Draft)

Ruolo di mediatore unico, politica non-monotona e divieto di cancellazione sono considerati stabili.

La struttura interna della credenza è interamente da progettare.

============================================================
END FILE
Path: 02_Objects/02_Workflow/03_Knowledge Base.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/04_Operational Frame.md
Type: markdown | Lines: 221 | Size: 6866 bytes
============================================================

# Operational Frame

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

---

# Definizione

## Scopo

Rappresentare la caratterizzazione della situazione operativa **sulla quale il framework ha deciso di operare**.

L'Operational Frame è un frame tipizzato ad **arietà fissa**, con semantica di slot.

Non descrive ciò che il framework crede sul contesto.

Descrive ciò che il framework ha impegnato come contesto di lavoro.

---

## Domanda Architetturale

> In quale situazione operativa il framework ha deciso di operare?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]].

---

## Output

Sezione **Operational Environment** del protocollo JaSP.

---

# Responsabilità

L'Operational Frame è responsabile esclusivamente del mantenimento degli slot impegnati.

Non è responsabile di:

- inferire il contesto operativo, che è responsabilità del modello e viene rappresentata nella [[03_Knowledge Base]];
- rappresentare l'incertezza, che risiede nella credenza referenziata;
- crescere quando emergono nuove dimensioni del problema;
- decidere quali slot ignoti debbano essere risolti, che è responsabilità del [[08_Plan]].

---

# Motivazione progettuale

## Perché non è una vista sulla Knowledge Base

Ogni slot dell'Operational Frame corrisponde a una credenza, e si potrebbe sostenere che la sezione sia ridondante.

Non lo è, per tre ragioni indipendenti:

- **arietà fissa** — l'insieme degli slot è chiuso e noto a priori, mentre la Knowledge Base è un insieme aperto;
- **semantica di slot** — un valore sostituisce il precedente nella medesima posizione, mentre nella Knowledge Base nulla viene mai sostituito;
- **piattezza** — chi consuma il frame ha bisogno di un valore azionabile, non di una distribuzione di confidenza.

La gradazione resta a monte. L'impegno è categorico per costruzione.

## Perché lo scheletro con Unknown

Il **Test Case 05 — Chaos Test** parte con `Mission: Unknown` e `Platform: Unknown`.

Un campo mancante sarebbe ambiguo: non noto, non applicabile, non ancora richiesto.

Uno slot a `Unknown` è un **buco dichiarato, con un nome**, sul quale il [[08_Plan]] può costruire Goal diagnostici. È ciò che permette al framework di pianificare la propria ignoranza anziché subirla.

## Perché il commitment link

Nel **Test Case 05**, alla terza iterazione, il framework impegna `Mission: Incident Response` sulla base di una credenza con confidenza 0.7.

Alla quarta iterazione emergono evidenze contrarie e la confidenza scende a 0.2.

Nella V0 la Knowledge Base si aggiornava e l'Operational Frame **no**: nessun meccanismo collegava le due rappresentazioni. Il Workflow diventava internamente incoerente, e l'incoerenza era invisibile a qualunque validatore di schema.

Il commitment link sostituisce una copia con un riferimento. Non introduce sincronizzazione: la propagazione resta derivata.

---

# Politica di mutazione

**Revisionabile per sostituzione.**

## Operazioni ammesse

- `Unknown` → valore impegnato;
- valore impegnato → valore rivisto;
- valore impegnato → `Unknown`, quando la credenza referenziata cade.

## Operazioni vietate

- aggiunta o rimozione di slot;
- impegno privo di commitment link;
- rappresentazione dell'ignoranza tramite omissione dello slot;
- copia della confidenza della credenza referenziata.

## Sulla regressione a Unknown

Uno slot già popolato può tornare `Unknown`.

È la conseguenza diretta del **Principio del Ciclo di Vita Unico**: uno stato che può regredire non è uno stato di maturità del Workflow, ma una proprietà locale di un singolo slot.

---

# Relazioni

## Con la Knowledge Base

Ogni slot popolato referenzia la credenza che lo giustifica.

La relazione è unidirezionale: la [[03_Knowledge Base]] non conosce gli impegni che la referenziano.

## Con il Plan

Gli slot a `Unknown` sono candidati alla generazione di Goal diagnostici.

**Sono candidati, non obblighi.**

Un `Unknown` genera un Goal soltanto se blocca lo Strategic Goal. In assenza di questa guardia il framework perseguirebbe obiettivi per completare lo schema anziché per risolvere il problema — pianificazione guidata dallo schema, che viola il Principio della Minimalità.

## Con JaSP

Alimenta integralmente la sezione **Operational Environment**.

I valori `Unknown` vengono proiettati esplicitamente, non omessi.

## Con lo Strato Ancorato

**Nessuna relazione diretta**, in ottemperanza all'Invariante di Stratificazione.

---

# Principi architetturali applicabili

---

## Principio dell'Ignoranza Tipizzata

L'assenza di conoscenza è rappresentata da uno slot esplicitamente `Unknown`, mai dall'assenza dello slot.

---

## Principio della Commitment Esplicita

Ogni slot popolato referenzia la credenza che lo giustifica.

---

## Principio dello Scheletro Fisso

L'insieme degli slot è chiuso e identico per ogni sessione, indipendentemente dal dominio del problema.

---

## Principio Primitivo/Derivato

La confidenza non viene copiata nello slot.

Lo stato "da rivedere" di uno slot è derivato dalla confidenza della credenza referenziata, non persistito.

---

# Questioni aperte

---

## 1. Origine dell'insieme degli slot

L'insieme attuale deriva dalla struttura della sezione Operational Environment di JaSP: Mission, Environment, Platform, Execution Context, Current Asset, Asset Role, Abstraction Level.

Questo crea una tensione con il principio secondo cui il Workflow non replica la forma di JaSP.

La coincidenza è **temporaneamente accettabile** perché Operational Environment è già di per sé un frame ad arietà fissa, ma va rivalidata: se in futuro JaSP riorganizzasse quella sezione, l'Operational Frame non dovrebbe seguirla automaticamente.

---

## 2. Asset multipli

Il frame prevede un singolo `Current Asset`.

Il **Test Case 01** coinvolge simultaneamente immagine disco, dump di memoria, log di sistema, log di firewall e cattura di rete. La valutazione originale del test aveva già rilevato che la molteplicità delle sorgenti non trovava rappresentazione.

Il **Test Case 05** coinvolge più host.

Non è deciso se la molteplicità appartenga a questa sezione, all'[[02_Artifact Index]], o alla [[03_Knowledge Base]].

**È la questione aperta più significativa di questa sezione.**

---

## 3. Chi decide la regressione a Unknown

È stabilito che uno slot possa regredire.

Non è stabilito se la regressione avvenga automaticamente al di sotto di una soglia di confidenza, oppure richieda un atto esplicito del Planner.

La domanda è la stessa della questione 3 di [[03_Knowledge Base]] e va decisa contestualmente.

---

## Stato della sezione

Versione: 0.1 (Draft)

Semantica di slot, arietà fissa, ignoranza tipizzata e commitment link sono considerati stabili.

L'insieme concreto degli slot è provvisorio e dipende dalla questione 2.

============================================================
END FILE
Path: 02_Objects/02_Workflow/04_Operational Frame.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/05_Decision Criteria.md
Type: markdown | Lines: 256 | Size: 7619 bytes
============================================================

# Decision Criteria

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Introdotta in: **V1** (modifica M1)

---

# Definizione

## Scopo

Rappresentare gli ordinamenti di preferenza che il framework applica quando deve scegliere tra alternative **tutte ammissibili**.

Un Decision Criterion non vieta nulla.

Un Decision Criterion non definisce obiettivi.

Rappresenta esclusivamente ciò che il framework preferisce, a parità di ammissibilità.

---

## Domanda Architetturale

> A parità di ammissibilità, cosa preferisce il framework?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]].

---

## Output

- Input della funzione di **Priority**, che resta derivata
- Futura sezione **Decision Context** del protocollo JaSP

---

# Responsabilità

I Decision Criteria sono responsabili esclusivamente della rappresentazione delle preferenze.

Non sono responsabili di:

- vietare azioni, che è responsabilità di [[06_Action Constraints]];
- definire obiettivi, che è responsabilità di [[08_Plan]];
- calcolare la Priority, che è derivata e responsabilità del Planner;
- risolvere i conflitti tra preferenze concorrenti.

---

# Motivazione progettuale

## L'evidenza

Il **Test Case 03 — Incident Response** produce sette elementi trattati come vincoli. Tre di essi non vietano nulla:

```
Prioritize containment over investigation
Prefer low-risk containment actions first
Minimize response time
```

Non sono Constraint, perché non proibiscono.

Non sono Goal, perché non sono stati di conoscenza da raggiungere.

Non sono credenze, perché non descrivono il mondo.

Nella V0 questi elementi erano letteralmente privi di collocazione.

## La distinzione operativa

| | Enunciato | Fallimento |
|---|---|---|
| **Action Constraint** | *non puoi fare X* | danno |
| **Decision Criterion** | *tra A e B, preferisci A* | piano subottimo ma valido |

È un'applicazione diretta del **Principio della Divergenza dei Fallimenti**: le due categorie non falliscono nello stesso modo e non possono condividere contenitore.

## Il motivo architetturale decisivo

La V0 aveva rimosso la **Priority** dal Plan perché derivata, applicando correttamente il Principio Primitivo/Derivato.

Ma la funzione di valutazione della Priority prende in input esattamente questi criteri.

Senza una casa per gli input, la Priority **non era derivabile dal Workflow**: la V0 aveva eliminato un campo derivato lasciando i suoi ingredienti fuori dal modello, risultando internamente incoerente rispetto alla propria regola.

I Decision Criteria non sono una sezione aggiunta per completezza. Sono la riparazione di quell'incoerenza.

## Precedente già rilevato nel progetto

La valutazione originale del Test Case 03 aveva già intercettato il fenomeno **lato JaSP**, formulandolo come:

> Constraint = *"non puoi fare X"*
> Decision Context = *"tra A e B, preferisci A perché il tempo è critico"*

Il crash test mostra che l'origine del problema non è nel protocollo ma **a monte, nel modello dati**.

---

# Politica di mutazione

**Revisionabile additiva**, prevalentemente stabile.

## Operazioni ammesse

- aggiunta di un nuovo criterio;
- revisione di un criterio esistente;
- ritiro esplicito, con motivazione.

## Operazioni vietate

- rimozione silenziosa;
- impegno privo di commitment link.

## Sulla stabilità

I Decision Criteria nascono quasi interamente al bootstrap, poiché derivano dall'urgenza, dalle priorità e dai trade-off impliciti nella richiesta dell'utente.

Evolvono raramente, ma possono farlo: un incidente che si rivela più grave del previsto può introdurre una preferenza per il contenimento che inizialmente non esisteva.

---

# Relazioni

## Con la Knowledge Base

Ogni criterio referenzia la credenza che lo giustifica.

Vale anche per i criteri dichiarati esplicitamente dall'utente: la dichiarazione diventa prima una credenza con provenienza `request`, poi un impegno.

## Con il Plan

I Decision Criteria sono consumati insieme al [[08_Plan]] e alla [[03_Knowledge Base]] per derivare la **Priority** dei Goal e selezionare il Current Goal.

È la relazione più importante di questa sezione: senza di essa la selezione del Current Goal sarebbe arbitraria o cablata.

## Con gli Action Constraints

Sezione **gemella per origine** — spesso i due insiemi nascono dalla stessa frase dell'utente — ma **distinta per fallimento**.

Il confine operativo è ancora da rendere preciso: vedi questione aperta 4.

## Con JaSP

**Nessuna sezione dell'attuale protocollo.**

Questo rende i Decision Criteria l'unica sezione del Workflow attualmente non proiettata.

Non viola il **Principio dello Scheletro Fisso**: la sezione non esiste per un fabbisogno di dominio, ma per un fabbisogno del framework — la derivabilità della Priority. Il suo consumatore attuale è il Planner, non il modello.

Alimenterà la futura sezione **Decision Context** già prevista nella roadmap di JaSP.

---

# Principi architetturali applicabili

---

## Principio della Divergenza dei Fallimenti

Un criterio ignorato produce un piano subottimo ma valido.

Un vincolo violato produce un danno.

Le due categorie appartengono a sezioni diverse.

---

## Principio Primitivo/Derivato

Questa sezione esiste affinché la Priority possa restare derivata.

Ogni input di una derivazione deve avere una casa primitiva nel Workflow.

---

## Principio della Commitment Esplicita

Ogni criterio referenzia la credenza che lo giustifica.

---

## Principio della Minimalità

Devono essere rappresentati esclusivamente i criteri che modificano effettivamente una scelta.

Un criterio che non discrimina tra alternative non appartiene a questa sezione.

---

# Questioni aperte

---

## 1. Struttura dell'ordinamento

Il **Test Case 03** produce un **ordinamento parziale**: alcune coppie sono confrontabili, altre no.

Non è deciso se serva un ordinamento totale, un ordinamento parziale, o un sistema pesato.

L'ordinamento parziale è probabilmente sufficiente e certamente più onesto, ma richiede una politica per le coppie non confrontabili.

---

## 2. Criteri in conflitto

Nel **Test Case 03**, *minimize response time* e *prefer low-risk actions first* possono entrare in conflitto diretto: l'azione più rapida è spesso la più invasiva.

Non è deciso se il conflitto vada risolto nel Workflow — tramite un meta-ordinamento — oppure delegato alla funzione di Priority, oppure esposto al modello perché lo risolva contestualmente.

**È la questione aperta più significativa di questa sezione.**

---

## 3. Ambito di validità

Un criterio può valere solo in una fase della sessione.

*Prioritize containment over investigation* è ragionevole durante l'emergenza e diventa controproducente una volta ottenuto il contenimento.

Se l'ambito debba essere rappresentato esplicitamente, derivato dallo stato del Plan, o ignorato in V1, non è deciso.

---

## 4. Confine con gli Action Constraints

Il **Test Case 04** dichiara dodici ore a disposizione.

Una scadenza rigida è un [[06_Action Constraints|Action Constraint]]. Una tendenza a minimizzare il tempo è un Decision Criterion.

La stessa frase dell'utente può produrre entrambi, e il criterio di smistamento non è ancora operativo.

Regola provvisoria: se il superamento produce un **fallimento**, è un vincolo; se produce un **risultato peggiore**, è un criterio.

---

## Stato della sezione

Versione: 0.1 (Draft)

Esistenza, scopo e motivazione architetturale sono considerati stabili.

La struttura dell'ordinamento e la gestione dei conflitti sono interamente da progettare.

============================================================
END FILE
Path: 02_Objects/02_Workflow/05_Decision Criteria.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/06_Action Constraints.md
Type: markdown | Lines: 244 | Size: 7313 bytes
============================================================

# Action Constraints

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Origine: scissione del Constraint Set della V0 (modifica M2)

---

# Definizione

## Scopo

Rappresentare i vincoli che limitano ciò che il framework **può fare nel mondo**.

Un Action Constraint è verificato **prima** di agire.

Un Action Constraint **non esprime preferenze**: esprime impossibilità.

---

## Domanda Architetturale

> Cosa il framework non può fare?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]].

---

## Output

Sezione **Constraints** del protocollo JaSP.

Interrogata dal Planner prima di ogni decisione e dall'Executor prima di ogni azione.

---

# Responsabilità

Gli Action Constraints sono responsabili esclusivamente della rappresentazione dei limiti dell'azione.

Non sono responsabili di:

- dedurre o generare nuovi vincoli, che emergono come credenze nella [[03_Knowledge Base]];
- rappresentare preferenze, che appartengono a [[05_Decision Criteria]];
- vincolare la forma della risposta, che appartiene a [[07_Output Constraints]];
- **verificare** il rispetto dei vincoli, che è responsabilità dei componenti che agiscono.

Questa sezione rappresenta i vincoli. Non li applica.

---

# Motivazione progettuale

## Perché separati dalla Knowledge Base

Un vincolo poggia su una credenza, e si potrebbe sostenere che sia una vista sulla Knowledge Base.

La ragione della separazione è il **Principio della Divergenza dei Fallimenti**:

- credere una cosa falsa è uno stato epistemico correggibile;
- violare un vincolo è un **danno**, spesso irreversibile e sempre esterno al framework.

Le due categorie richiedono inoltre modalità di accesso opposte: la Knowledge Base viene esplorata, gli Action Constraints vengono interrogati integralmente prima di ogni singola azione.

## Perché separati dagli Output Constraints

Il crash test sul **Test Case 01** ha mostrato che il Constraint Set della V0 conteneva due specie incompatibili:

| Vincolo | Verificato da | Quando |
|---|---|---|
| *Do not modify original evidence* | Planner · Executor | **prima** di agire |
| *No Internet access* | Planner · Executor | prima di agire |
| *Every conclusion must be supported by evidence* | proiezione in Required Output | **dopo**, sulla risposta |
| *Every hypothesis must specify its confidence level* | proiezione in Required Output | dopo, sulla risposta |

Consumatore diverso, momento di valutazione diverso, modo di fallire diverso.

Quattro vincoli su sei del caso appartenevano alla seconda specie: non era un caso limite, era la maggioranza.

## Perché additivi e non sostitutivi

Un vincolo rilassato silenziosamente è **indistinguibile** da un vincolo dimenticato.

In un dominio in cui la violazione produce danni reali, questa indistinguibilità è inaccettabile. Il rilassamento deve quindi essere un atto esplicito e motivato, non l'effetto collaterale di un aggiornamento.

---

# Politica di mutazione

**Revisionabile prevalentemente additiva.**

## Operazioni ammesse

- aggiunta di un nuovo vincolo;
- inasprimento di un vincolo esistente;
- rilassamento esplicito, con motivazione registrata.

## Operazioni vietate

- rimozione silenziosa;
- rilassamento privo di atto esplicito;
- impegno privo di commitment link.

---

# Relazioni

## Con la Knowledge Base

Ogni vincolo referenzia la credenza che lo giustifica.

Vale per i vincoli dichiarati dall'utente — *"l'utente ha dichiarato di non modificare le evidenze"* — quanto per quelli scoperti durante l'esecuzione.

La differenza tra le due origini è epistemicamente rilevante e apre la questione 2.

## Con il Plan

Gli Action Constraints filtrano lo spazio delle opzioni prima che i [[05_Decision Criteria]] lo ordinino.

L'ordine è significativo: si scarta l'inammissibile, poi si preferisce tra ciò che resta.

## Con l'Executor

L'Executor interroga questa sezione prima di ogni azione.

È l'unica sezione del Workflow che l'Executor consulta.

## Con la provenienza `caused`

Il vincolo *"every action must be reversible when possible"* del **Test Case 03** interagisce direttamente con la provenienza `caused` della [[03_Knowledge Base]].

L'obbligo di ripristino non è persistito da nessuna parte: è **derivato** applicando questo vincolo alle credenze `caused` ancora vere.

È un esempio concreto di come la disciplina primitivo/derivato eviti una sezione dedicata agli effetti collaterali.

## Con JaSP

Alimenta integralmente la sezione **Constraints**.

---

# Principi architetturali applicabili

---

## Principio della Sicurezza

Ogni decisione del framework deve rispettare tutti i vincoli di azione noti.

---

## Principio della Coerenza

Nessuna decisione può violare un vincolo già noto.

---

## Principio della Divergenza dei Fallimenti

Un vincolo violato produce un danno.

Questo lo separa sia dalle credenze sia dalle preferenze.

---

## Principio dell'Additività

Un vincolo può uscire dall'insieme solo tramite un atto esplicito.

---

## Principio della Commitment Esplicita

Ogni vincolo referenzia la credenza che lo giustifica.

---

# Questioni aperte

---

## 1. Vincoli condizionali

Il **Test Case 03** dichiara *operate only on the local machine*.

Il vincolo potrebbe valere solo durante la fase di contenimento e decadere in fase di analisi.

Se l'ambito di validità debba essere rappresentato, derivato dallo stato del [[08_Plan]], o escluso dalla V1, non è deciso.

La questione è simmetrica alla questione 3 di [[05_Decision Criteria]].

---

## 2. Asimmetria tra vincoli scoperti e vincoli di sicurezza

Un vincolo scoperto — *"il sistema è in produzione"* — poggia su una credenza con confidenza inferiore a 1.

Per il **Principio della Commitment Esplicita**, il crollo di quella credenza dovrebbe marcare il vincolo come da rivedere.

Ma un vincolo di sicurezza che decade automaticamente al calare della confidenza è **pericoloso**: l'incertezza dovrebbe rendere il framework più prudente, non meno.

Esiste quindi un'asimmetria tra lo strato epistemico e i vincoli di sicurezza che il Principio della Commitment Esplicita, così come formulato, non cattura.

**È la questione aperta più importante di questa sezione**, e potrebbe richiedere una qualificazione del principio in [[00_Workflow Overview]].

---

## 3. Chi verifica il rispetto

Questa sezione rappresenta i vincoli ma non li applica.

Non è deciso se la verifica competa al Planner, all'Executor, al Workflow Validator, o a un componente dedicato.

La decisione è fuori dal perimetro del Workflow, ma la sezione deve essere progettata in modo da renderla interrogabile in modo efficiente e completo.

---

## 4. Vincoli impliciti nel dominio

Alcuni vincoli non vengono mai dichiarati perché ovvi al professionista — *non distruggere le evidenze volatili prima di averle acquisite*.

Se debbano essere generati dalla Knowledge Infrastructure prevista nella roadmap, o restare a carico dell'utente, è fuori dal perimetro della V1 ma va registrato.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo, separazione dagli Output Constraints e politica additiva sono considerati stabili.

Il rapporto tra confidenza della credenza e forza del vincolo è irrisolto e va affrontato prima della progettazione dei campi.

============================================================
END FILE
Path: 02_Objects/02_Workflow/06_Action Constraints.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/07_Output Constraints.md
Type: markdown | Lines: 252 | Size: 7380 bytes
============================================================

# Output Constraints

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Origine: scissione del Constraint Set della V0 (modifica M2)

---

# Definizione

## Scopo

Rappresentare i vincoli che la **risposta prodotta** deve soddisfare.

Un Output Constraint non limita l'azione.

Un Output Constraint non definisce il contenuto della risposta.

Definisce esclusivamente le **proprietà** che la risposta deve possedere.

---

## Domanda Architetturale

> Quali proprietà deve possedere la risposta prodotta?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]], quasi interamente al bootstrap.

---

## Output

Contributo alla sezione **Required Output** del protocollo JaSP, che resta derivata.

---

# Responsabilità

Gli Output Constraints sono responsabili esclusivamente dei requisiti di forma della risposta.

Non sono responsabili di:

- definire **cosa** la risposta debba contenere, che deriva dal Current Goal e dagli Unknown aperti;
- limitare l'azione, che appartiene a [[06_Action Constraints]];
- verificare la conformità della risposta prodotta.

La distinzione tra **cosa** e **come** è la ragione d'essere di questa sezione.

---

# Motivazione progettuale

## L'evidenza

Il crash test sul **Test Case 01 — Digital Forensics** ha mostrato che quattro dei sei vincoli del caso non limitano l'azione:

```
Every conclusion must be supported by evidence
Every hypothesis must specify its confidence level
```

Questi vincoli non impediscono nulla al framework. Impongono proprietà alla conclusione.

Il **Test Case 04 — Pentesting** porta il fenomeno all'estremo: la ricostruzione dell'intero percorso professionale, ipotesi scartate incluse, è un requisito sulla **forma della risposta**, non sull'azione. In quel caso l'obiettivo dichiarato dall'utente non è eseguire un exploit, ma produrre una rappresentazione difendibile del processo seguito.

## Il motivo architetturale decisivo

Questa sezione è ciò che rende il **Required Output derivabile anziché persistito**.

```
Required Output  =  Current Goal          (cosa serve ora)
                 +  Unknown aperti        (cosa manca)
                 +  Output Constraints    (che forma deve avere)
```

Senza la scissione del Constraint Set, il Required Output avrebbe dovuto esistere come sezione autonoma del Workflow — con tutti i problemi di sincronizzazione che la V0 aveva già evitato altrove.

## Simmetria con i Decision Criteria

Le due modifiche strutturali della V1 non sono aggiunte indipendenti.

Entrambe esistono per **riparare la derivabilità**:

| Sezione | Rende derivabile |
|---|---|
| [[05_Decision Criteria]] | Priority |
| Output Constraints | Required Output |

La V0 applicava il Principio Primitivo/Derivato agli output senza garantire una casa agli input. La V1 chiude entrambe le lacune con lo stesso movimento.

---

# Politica di mutazione

**Revisionabile additiva**, molto stabile.

## Operazioni ammesse

- aggiunta di un nuovo requisito;
- inasprimento di un requisito esistente;
- rilassamento esplicito, con motivazione.

## Operazioni vietate

- rimozione silenziosa;
- impegno privo di commitment link.

## Sulla stabilità

È la sezione più stabile dello strato impegnato.

Nasce quasi interamente al bootstrap, poiché i requisiti di forma della risposta derivano dalle aspettative dell'utente, che raramente cambiano durante la sessione.

Un requisito può però emergere in corso d'opera: la scoperta di un contesto legale o di conformità può introdurre obblighi di documentazione inizialmente assenti.

---

# Relazioni

## Con la Knowledge Base

Ogni requisito referenzia la credenza che lo giustifica.

## Con il Plan

Il [[08_Plan]] fornisce il Current Goal, che determina **cosa** la risposta debba contenere.

Gli Output Constraints determinano **come**.

Le due sezioni concorrono al medesimo output derivato senza sovrapporsi.

## Con JaSP

Contribuisce parzialmente alla sezione **Required Output**, insieme al [[08_Plan]] e alla [[03_Knowledge Base]].

È l'unica sezione del Workflow che alimenta una sezione JaSP **derivata** anziché diretta.

## Con Framework Response e Human Response

Alcuni requisiti riguardano la risposta destinata all'utente, altri quella destinata al framework.

Questa sezione **non distingue ancora** i due destinatari: vedi questione aperta 1.

---

# Principi architetturali applicabili

---

## Principio della Divergenza dei Fallimenti

Un Output Constraint violato produce una risposta malformata — recuperabile.

Un [[06_Action Constraints|Action Constraint]] violato produce un danno — spesso no.

I due gruppi non condividono contenitore.

---

## Principio Primitivo/Derivato

Questa sezione esiste affinché il Required Output possa restare derivato.

---

## Principio della Utilità

Ogni requisito rappresentato deve essere effettivamente utilizzato.

Un requisito che non modifica né la risposta né una decisione del framework non appartiene a questa sezione.

---

## Principio della Commitment Esplicita

Ogni requisito referenzia la credenza che lo giustifica.

---

# Questioni aperte

---

## 1. Destinatario del requisito

**Cinque test case consecutivi** hanno rilevato lo stesso schema nella sezione Required Output di JaSP:

- alcune informazioni sono destinate al Planner;
- altre alla Framework Response;
- altre esclusivamente alla Human Response.

Elementi come `Goal Graph updates` o `Recommended next objective` non servono all'utente: servono al framework.

Se gli Output Constraints debbano dichiarare il proprio destinatario è la questione più rilevante di questa sezione, e **non è decidibile prima della progettazione della Framework Response**.

È la manifestazione locale della dipendenza circolare dichiarata in [[00_Workflow Overview]]:

```
Workflow ← Required Output ← Framework Response ← Workflow
```

---

## 2. Ambito temporale

Alcuni requisiti valgono per ogni iterazione — *ogni conclusione supportata da evidenza*.

Altri valgono solo per la risposta finale — la ricostruzione completa del percorso richiesta dal **Test Case 04**.

Applicare i secondi ad ogni iterazione produrrebbe un costo cognitivo inutile e violerebbe il Principio della Minimalità di JaSP.

Se l'ambito debba essere rappresentato o derivato dallo stato del [[08_Plan]] non è deciso.

---

## 3. Verifica della conformità

Non è deciso chi verifichi che la risposta prodotta soddisfi effettivamente i requisiti, né cosa accada in caso di violazione: rigetto della risposta, richiesta di correzione al modello, o annotazione.

La decisione è fuori dal perimetro del Workflow ma condiziona la struttura interna del requisito, che deve essere formulato in modo verificabile.

---

## 4. Validazione definitiva bloccata

La scelta di mantenere il Required Output derivato regge su tutti i test case eseguiti.

La validazione definitiva richiede la progettazione della **Framework Response**, come già previsto dalla nota sulla sezione Required Output di JaSP.

Fino ad allora questa sezione va considerata **provvisoria per costruzione**, non per incompletezza.

---

## Stato della sezione

Versione: 0.1 (Draft)

Esistenza, separazione dagli Action Constraints e ruolo nella derivabilità del Required Output sono considerati stabili.

La struttura interna dipende dalla progettazione della Framework Response.

============================================================
END FILE
Path: 02_Objects/02_Workflow/07_Output Constraints.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/08_Plan.md
Type: markdown | Lines: 311 | Size: 11142 bytes
============================================================

# Plan

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

---

# Definizione

## Scopo

Rappresentare la pianificazione che il framework ha **adottato**.

Il Plan comprende lo Strategic Goal, il Goal Graph e il Current Goal.

Il Plan **non rappresenta conoscenza sul mondo**.

Rappresenta gli obiettivi su cui il framework si è impegnato, sulla base della conoscenza attualmente disponibile.

---

## Domanda Architetturale

> Quali obiettivi il framework ha adottato, e quale sta perseguendo ora?

---

## Input

- Commitment del Planner su credenze della [[03_Knowledge Base]]
- Proposte di aggiornamento della pianificazione contenute nella Framework Response

---

## Output

- Sezione **Goal** del protocollo JaSP
- Contributo al **Required Output** derivato, tramite il Current Goal

---

# Responsabilità

Il Plan è responsabile esclusivamente della rappresentazione della pianificazione adottata e delle sue invarianti strutturali.

Non è responsabile di:

- **generare** la pianificazione, che nasce dal ragionamento del modello ed entra nel Workflow come credenza;
- calcolare la **Priority**, che resta derivata;
- rappresentare procedure, comandi od operazioni, poiché un Goal descrive uno stato di conoscenza da raggiungere e mai il modo di raggiungerlo;
- decidere **come** un Goal venga perseguito, che è responsabilità dell'Executor.

---

# Motivazione progettuale

## Perché il Plan è una sezione e non un insieme di credenze

Durante la revisione architetturale è emersa un'obiezione sostanziale: il Goal Graph è conoscenza che il framework possiede della propria missione, e potrebbe quindi appartenere alla Knowledge Base.

L'obiezione è corretta e la stratificazione la risolve senza doverla respingere:

- la **credenza** che giustifica un obiettivo — *"per ricostruire l'incidente occorre identificare il vettore iniziale"* — appartiene alla [[03_Knowledge Base]];
- l'**adozione** di quell'obiettivo appartiene al Plan.

Il Plan contiene atti di impegno, non proposizioni.

A questo si aggiungono due ragioni indipendenti:

- il Plan possiede **invarianti strutturali** che la Knowledge Base non ha e non può avere, essendo un insieme aperto privo di vincoli di forma;
- il Plan ha un **writer unico**, mentre la Knowledge Base riceve contributi da più fonti.

Collocare il grafo nella Knowledge Base significherebbe rinunciare a qualunque validazione strutturale della pianificazione.

## Perché la Priority resta fuori

La funzione di valutazione della Priority viene applicata ad ogni iterazione e considera dipendenze, impatto sullo Strategic Goal, conoscenza disponibile e producibile, costo operativo, tempo stimato e consumo di risorse.

Un valore ricalcolato ad ogni ciclo e persistito nel modello introduce un problema di invalidazione **dentro** la source of truth: un Goal aggiornato senza ricalcolo produce un Workflow internamente incoerente, invisibile a qualunque validatore di schema.

La derivazione è oggi completa:

```
Priority = f( Plan , Decision Criteria , Knowledge Base )
```

L'introduzione di [[05_Decision Criteria]] nella V1 è ciò che ha reso questa derivazione possibile. Nella V0 gli input della funzione non avevano collocazione.

## Perché è la sezione più volatile

Nel **Test Case 05 — Chaos Test** il framework non conosce inizialmente il dominio del problema: il primo obiettivo non è risolvere l'incidente, ma capire quale incidente si stia affrontando.

Al riconoscimento del dominio, alla terza iterazione, il Goal Graph viene ristrutturato in profondità.

Questa non è una patologia: è il comportamento atteso di un pianificatore incrementale, ed è la ragione per cui il Plan ha la politica di mutazione più permissiva del Workflow.

---

# Invarianti strutturali

A differenza di ogni altra sezione, il Plan deve soddisfare invarianti verificabili dopo **ogni** scrittura.

- lo Strategic Goal è unico;
- il grafo delle dipendenze è **aciclico**;
- ogni Goal è connesso allo Strategic Goal, direttamente o transitivamente;
- ogni dipendenza referenzia un Goal esistente;
- il Current Goal è **unico**;
- il Current Goal appartiene al grafo;
- il Current Goal è nello stato `Active`.

La verifica di queste invarianti è la responsabilità principale del Workflow Validator relativamente a questa sezione.

---

# Politica di mutazione

**Revisionabile strutturale.** È la sezione più volatile del Workflow.

## Operazioni ammesse

- creazione di un Goal;
- decomposizione di un Goal in sotto-Goal;
- modifica di stato, descrizione, dipendenze o success condition;
- collegamento e scollegamento di nodi;
- riordino;
- sostituzione del Current Goal.

## Operazioni vietate

- modifica dello Strategic Goal durante la sessione;
- qualunque scrittura che violi un'invariante strutturale;
- persistenza della Priority;
- impegno privo di commitment link;
- Current Goal multiplo, assente o esterno al grafo.

---

# Relazioni

## Con la Knowledge Base

Duplice, e va tenuta distinta.

**In ingresso** — ogni Goal referenzia la credenza che lo giustifica, tramite commitment link.

**In verifica** — la Success Condition di un Goal si valuta **contro la Knowledge Base**, non contro l'esecuzione.

Un Goal è completato quando la conoscenza necessaria è stata acquisita, indipendentemente dalle operazioni svolte. Un'operazione può riuscire senza produrre conoscenza, e in tal caso il Goal resta aperto.

## Con la Framework Response

Il modello **propone** aggiornamenti della pianificazione. Non li applica.

Per l'Invariante di Stratificazione, una proposta entra nel Workflow come credenza — *"il modello, ragionando sullo stato corrente, ritiene necessario un nuovo obiettivo"* — con provenienza `model`.

Solo successivamente il Planner decide se impegnarsi su di essa.

Questa è la ragione formale per cui il Planner non è un semplice esecutore delle indicazioni del modello: il modello propone, il framework dispone, e la distinzione è registrata nella struttura del Workflow anziché affidata alla disciplina implementativa.

## Con i Decision Criteria

Consumati insieme al Plan per derivare la Priority e selezionare il Current Goal.

## Con gli Action Constraints

L'ordine è significativo: [[06_Action Constraints]] scarta l'inammissibile, [[05_Decision Criteria]] ordina ciò che resta.

## Con l'Operational Frame

Gli slot `Unknown` di [[04_Operational Frame]] sono **candidati** alla generazione di Goal diagnostici.

Un `Unknown` genera un Goal soltanto se blocca lo Strategic Goal. In assenza di questa guardia il framework perseguirebbe obiettivi per completare lo schema anziché per risolvere il problema.

## Con gli Output Constraints

Il Plan fornisce **cosa** serve ora, tramite il Current Goal.

[[07_Output Constraints]] fornisce **come** deve essere formulato.

Le due sezioni concorrono al Required Output derivato senza sovrapporsi.

## Con JaSP

Alimenta integralmente la sezione **Goal**.

---

# Principi architetturali applicabili

I primi quattro principi sono condivisi con la sezione Goal del protocollo JaSP e non vengono qui riformulati.

---

## Principio della Pianificazione Incrementale

Il framework non costruisce mai il piano completo fin dall'inizio.

---

## Principio della Decomposizione Progressiva

Un obiettivo può essere suddiviso quando la conoscenza disponibile non è sufficiente al suo completamento.

---

## Principio della Conoscenza Corrente

Il framework non costruisce il piano ideale, ma il miglior piano compatibile con le informazioni attualmente note.

---

## Principio della Minimalità

Viene selezionato il Goal che massimizza l'acquisizione di conoscenza al minor costo operativo disponibile.

---

## Principio della Commitment Esplicita

Ogni Goal referenzia la credenza che lo giustifica.

---

## Principio Primitivo/Derivato

La Priority non è persistita.

---

## Principio della Divergenza dei Fallimenti

Un piano subottimo è recuperabile.

Questo separa il Plan dagli Action Constraints, la cui violazione produce un danno, e giustifica la sua politica di mutazione permissiva.

---

# Questioni aperte

---

## 1. Immutabilità dello Strategic Goal

La specifica JaSP dichiara lo Strategic Goal stabile e invariante per l'intera durata della sessione.

Questo confligge con il **Principio della Commitment Esplicita**.

Lo Strategic Goal è un impegno su una credenza — *"l'utente vuole X"* — prodotta interpretando il [[01_Request Anchor]] al bootstrap. Se quell'interpretazione è sbagliata, l'immutabilità rende l'errore incorreggibile, e il **Test Case 05** dimostra che le interpretazioni iniziali possono essere errate.

Lo Strategic Goal è quindi l'unico elemento dello strato impegnato per cui il commitment link sarebbe inerte.

Le opzioni:

- l'immutabilità è reale e lo Strategic Goal è l'unica eccezione dichiarata al principio;
- l'immutabilità vale a un livello di astrazione sufficientemente alto da sopravvivere alla reinterpretazione del dominio;
- l'immutabilità va abbandonata in favore di una revisione esplicita e tracciata.

**È la questione aperta più importante di questa sezione.**

---

## 2. Eliminazione dei Goal e asimmetria con la Knowledge Base

Il Plan ammette l'eliminazione di Goal non più necessari.

La [[03_Knowledge Base]] vieta la cancellazione in qualunque circostanza, sul principio che uno stato attraversato dal framework non vada rimosso ma ritrattato.

Le due politiche sono asimmetriche, e il **Test Case 04** rende l'asimmetria problematica: la ricostruzione dell'intero percorso decisionale, ipotesi scartate incluse, difficilmente può escludere gli obiettivi abbandonati e le ragioni del loro abbandono.

L'insieme di stati attualmente previsto — `Pending`, `Active`, `Completed`, `Failed`, `Blocked` — non contempla l'abbandono.

Le opzioni: introdurre uno stato terminale di abbandono ed estendere il divieto di cancellazione anche al Plan, oppure delegare la memoria degli obiettivi abbandonati all'Execution Record.

La scelta dipende dalla decisione sul Persistent Context.

---

## 3. Momento del ricalcolo della Priority

È stabilito che la Priority sia derivata.

Non è stabilito quando venga calcolata, né se il risultato possa essere memorizzato per la durata di una singola iterazione senza violare il Principio Primitivo/Derivato.

La domanda è la stessa della questione 3 di [[03_Knowledge Base]] e va decisa contestualmente, prima della progettazione del Planner.

---

## 4. Terminazione della decomposizione

La specifica non pone alcun limite teorico alla profondità di decomposizione, il che è corretto sul piano concettuale.

Sul piano operativo, nulla impedisce attualmente a un framework in difficoltà di decomporre indefinitamente anziché agire.

Se il criterio di arresto appartenga al Plan, ai [[05_Decision Criteria]], o alla funzione di Priority, non è deciso.

---

## Stato della sezione

Versione: 0.1 (Draft)

Struttura, invarianti e separazione tra proposta del modello e impegno del framework sono considerati stabili.

Lo statuto dello Strategic Goal e la politica di eliminazione dei Goal sono irrisolti.

============================================================
END FILE
Path: 02_Objects/02_Workflow/08_Plan.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/02_Workflow/99_Workflow Open Questions.md
Type: markdown | Lines: 649 | Size: 21873 bytes
============================================================

# Workflow — Open Questions

---

## Stato

🔄 **Backlog attivo**

Versione: **1.0**

Riferimento: **Workflow V1**

---

# Definizione

## Scopo

Raccogliere in modo ordinato tutte le questioni architetturali rimaste aperte al termine della progettazione della Workflow V1.

Questo documento **non propone soluzioni**.

Rappresenta il backlog architetturale del Workflow e viene aggiornato durante la progettazione degli oggetti e dei componenti successivi, verificando progressivamente quali questioni si chiudono.

---

## Convenzioni

Ogni questione possiede un identificatore stabile nella forma `WQ-nn`, utilizzabile come riferimento dagli altri documenti del progetto.

Gli identificatori non vengono riassegnati. Una questione risolta mantiene il proprio identificatore e cambia esclusivamente stato.

**Stato** — `Aperta` · `In analisi` · `Risolta` · `Superata`

**Priorità**

- **Alta** — blocca il passo successivo della progettazione, oppure mette in discussione una decisione già consolidata;
- **Media** — richiede un componente non ancora progettato, ma non blocca il passo immediatamente successivo;
- **Bassa** — raffinamento rinviabile senza costo architetturale.

---

# Indice

| ID | Titolo | Sezione | Priorità | Stato |
|---|---|---|---|---|
| WQ-01 | Confine con il Persistent Context | Overview | Alta | Aperta |
| WQ-02 | Propagazione della revisione sugli impegni | Knowledge Base · Operational Frame | Alta | Aperta |
| WQ-03 | Asimmetria tra confidenza e forza del vincolo | Action Constraints | Alta | Aperta |
| WQ-04 | Immutabilità dello Strategic Goal | Plan | Alta | Aperta |
| WQ-05 | Molteplicità degli asset | Operational Frame | Alta | Aperta |
| WQ-06 | Destinatario dei requisiti di output | Output Constraints | Alta | Aperta |
| WQ-07 | Eliminazione dei Goal e asimmetria dell'abbandono | Plan · Knowledge Base | Media | Aperta |
| WQ-08 | Ciclo di vita dei payload | Artifact Index | Media | Aperta |
| WQ-09 | Struttura dell'ordinamento delle preferenze | Decision Criteria | Media | Aperta |
| WQ-10 | Criteri decisionali in conflitto | Decision Criteria | Media | Aperta |
| WQ-11 | Confine tra preferenza e vincolo | Decision Criteria · Action Constraints | Media | Aperta |
| WQ-12 | Ambito di validità degli impegni | Decision Criteria · Action Constraints | Media | Aperta |
| WQ-13 | Momento del calcolo della Priority | Plan | Media | Aperta |
| WQ-14 | Rappresentazione della confidenza | Knowledge Base | Media | Aperta |
| WQ-15 | Input multi-turno dell'utente | Request Anchor | Media | Aperta |
| WQ-16 | Verifica del rispetto degli Action Constraints | Action Constraints | Media | Aperta |
| WQ-17 | Verifica della conformità della risposta | Output Constraints | Media | Aperta |
| WQ-18 | Ambito temporale dei requisiti di output | Output Constraints | Media | Aperta |
| WQ-19 | Statuto di macro-sezione del Request Anchor | Request Anchor | Bassa | Aperta |
| WQ-20 | Origine dell'insieme degli slot | Operational Frame | Bassa | Aperta |
| WQ-21 | Partizione interna delle credenze | Knowledge Base | Bassa | Aperta |
| WQ-22 | Ipotesi mutuamente esclusive | Knowledge Base | Bassa | Aperta |
| WQ-23 | Granularità del riferimento all'artefatto | Artifact Index | Bassa | Aperta |
| WQ-24 | Artefatti volatili | Artifact Index | Bassa | Aperta |
| WQ-25 | Terminazione della decomposizione | Plan | Bassa | Aperta |
| WQ-26 | Vincoli impliciti nel dominio | Action Constraints | Bassa | Aperta |

---

# Priorità Alta

---

## WQ-01 — Confine con il Persistent Context

**Problema**

Non è deciso se Execution Record e Session Frame siano oggetti autonomi oppure debbano essere assorbiti dal Workflow.

Entrambi sono già referenziati da più sezioni della V1 senza possedere uno statuto formale.

**Sezione** — [[00_Workflow Overview]]

**Perché non è risolvibile ora**

La decisione riguarda il perimetro del Workflow, non il suo contenuto. Definirla richiede di progettare i due oggetti candidati, cosa non ancora avvenuta.

**Cosa serve** — progettazione di **Execution Record** e **Session Frame**

**Priorità** — **Alta**

**Note** — blocca WQ-07 e WQ-08. È la questione con il maggior numero di dipendenze del backlog.

---

## WQ-02 — Propagazione della revisione sugli impegni

**Problema**

Il Principio della Commitment Esplicita stabilisce che il crollo di confidenza di una credenza marchi come da rivedere gli impegni che la referenziano.

Non è stabilito **quando** la propagazione venga calcolata, né se un impegno il cui supporto è interamente ritrattato debba decadere automaticamente o richiedere un atto esplicito.

**Sezione** — [[03_Knowledge Base]] · [[04_Operational Frame]]

**Perché non è risolvibile ora**

È una questione di responsabilità, non di modello dati: definisce cosa il Planner debba fare ad ogni iterazione e cosa il Workflow Validator debba controllare.

**Cosa serve** — progettazione del **Planner** e del **Workflow Validator**

**Priorità** — **Alta**

**Note** — collegata a WQ-13. Va decisa prima della progettazione del Planner, non durante.

---

## WQ-03 — Asimmetria tra confidenza e forza del vincolo

**Problema**

Un vincolo scoperto poggia su una credenza con confidenza inferiore a 1.

Applicando il Principio della Commitment Esplicita, il calo di quella confidenza indebolirebbe il vincolo. Per un vincolo di sicurezza il comportamento corretto è l'opposto: l'incertezza dovrebbe rendere il framework più prudente.

Il principio, così come formulato in [[00_Workflow Overview]], non cattura questa asimmetria.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

Mette in discussione un principio già consolidato. Una qualificazione affrettata rischierebbe di indebolire il principio anche dove funziona correttamente.

**Cosa serve** — revisione del **Principio della Commitment Esplicita**, con evidenze da nuovi crash test orientati alla sicurezza

**Priorità** — **Alta**

---

## WQ-04 — Immutabilità dello Strategic Goal

**Problema**

La specifica JaSP dichiara lo Strategic Goal invariante per l'intera durata della sessione.

Lo Strategic Goal è però un impegno su una credenza prodotta interpretando il [[01_Request Anchor]] al bootstrap. Se l'interpretazione è errata, l'immutabilità rende l'errore incorreggibile.

È l'unico elemento dello strato impegnato per cui il commitment link risulterebbe inerte.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Il conflitto è tra una specifica JaSP già stabile e un principio del Workflow già consolidato. Risolverlo richiede di stabilire quale dei due prevalga, decisione che eccede il perimetro del Workflow.

**Cosa serve** — revisione congiunta di `02_Objects/03_JASP/03_Goal.md` e del **Principio della Commitment Esplicita**

**Priorità** — **Alta**

---

## WQ-05 — Molteplicità degli asset

**Problema**

L'Operational Frame prevede un singolo `Current Asset`.

Il Test Case 01 coinvolge simultaneamente cinque sorgenti di evidenza; il Test Case 05 coinvolge più host. Non è deciso se la molteplicità appartenga all'Operational Frame, all'[[02_Artifact Index]] o alla [[03_Knowledge Base]].

**Sezione** — [[04_Operational Frame]]

**Perché non è risolvibile ora**

La collocazione dipende da come venga rappresentata la relazione tra asset ed evidenza, che è una decisione di campo su tre sezioni contemporaneamente.

**Cosa serve** — progettazione dei campi di **Operational Frame**, **Artifact Index** e **Knowledge Base**

**Priorità** — **Alta**

**Note** — rilevata già nella valutazione originale del Test Case 01, prima della progettazione del Workflow.

---

## WQ-06 — Destinatario dei requisiti di output

**Problema**

Cinque test case consecutivi hanno rilevato che il Required Output mescola informazioni destinate al Planner, alla Framework Response e alla Human Response.

Non è deciso se un Output Constraint debba dichiarare il proprio destinatario.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

È la manifestazione locale della dipendenza circolare `Workflow ← Required Output ← Framework Response ← Workflow`. La decisione richiede che almeno uno dei consumatori esista.

**Cosa serve** — progettazione di **Framework Response** e **Human Response**

**Priorità** — **Alta**

**Note** — da questa questione dipende la validazione definitiva della scelta di mantenere il Required Output derivato, che è una delle decisioni centrali della V1.

---

# Priorità Media

---

## WQ-07 — Eliminazione dei Goal e asimmetria dell'abbandono

**Problema**

Il Plan ammette l'eliminazione di Goal; la Knowledge Base vieta la cancellazione in qualunque circostanza.

Il Test Case 04 richiede la ricostruzione dell'intero percorso decisionale, che difficilmente può escludere gli obiettivi abbandonati. L'insieme di stati previsto per un Goal non contempla l'abbandono.

**Sezione** — [[08_Plan]] · [[03_Knowledge Base]]

**Perché non è risolvibile ora**

La memoria degli obiettivi abbandonati potrebbe appartenere al Plan oppure all'Execution Record, il cui statuto non è deciso.

**Cosa serve** — progettazione dell'**Execution Record** (WQ-01)

**Priorità** — **Media**

---

## WQ-08 — Ciclo di vita dei payload

**Problema**

L'Artifact Index è append-only, ma i contenuti referenziati vivono all'esterno del Workflow.

Non è definito chi ne governi persistenza, posizione e retention, né cosa accada quando un riferimento non è più risolvibile.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

La responsabilità della persistenza appartiene a un oggetto non ancora definito.

**Cosa serve** — progettazione di **Execution Record** e **Session Frame** (WQ-01)

**Priorità** — **Media**

---

## WQ-09 — Struttura dell'ordinamento delle preferenze

**Problema**

Il Test Case 03 produce un ordinamento parziale delle preferenze. Non è deciso se serva un ordinamento totale, parziale o pesato, né quale politica applicare alle coppie non confrontabili.

**Sezione** — [[05_Decision Criteria]]

**Perché non è risolvibile ora**

La struttura dell'ordinamento è determinata dalla funzione che lo consuma, non ancora progettata.

**Cosa serve** — progettazione della **funzione di Priority** nel **Planner**

**Priorità** — **Media**

---

## WQ-10 — Criteri decisionali in conflitto

**Problema**

Due criteri possono entrare in conflitto diretto: nel Test Case 03 l'azione più rapida è anche la più invasiva.

Non è deciso se il conflitto vada risolto nel Workflow tramite un meta-ordinamento, delegato alla funzione di Priority, o esposto al modello.

**Sezione** — [[05_Decision Criteria]]

**Perché non è risolvibile ora**

La scelta determina se la risoluzione sia deterministica o richieda inferenza, distinzione che appartiene alla progettazione del Planner.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

---

## WQ-11 — Confine tra preferenza e vincolo

**Problema**

La stessa dichiarazione dell'utente può produrre un Action Constraint o un Decision Criterion.

La regola provvisoria — se il superamento produce un fallimento è un vincolo, se produce un risultato peggiore è un criterio — non è ancora operativa.

**Sezione** — [[05_Decision Criteria]] · [[06_Action Constraints]]

**Perché non è risolvibile ora**

Lo smistamento avviene durante l'interpretazione della richiesta, che è responsabilità della componente inferenziale del Planner.

**Cosa serve** — progettazione del **Planner** (bootstrap semantico)

**Priorità** — **Media**

---

## WQ-12 — Ambito di validità degli impegni

**Problema**

Un criterio decisionale o un vincolo di azione possono valere solo in una fase della sessione.

*Prioritize containment over investigation* è ragionevole durante l'emergenza e controproducente dopo il contenimento. *Operate only on the local machine* potrebbe valere solo in fase di contenimento.

Non è deciso se l'ambito debba essere rappresentato esplicitamente o derivato dallo stato del [[08_Plan]].

**Sezione** — [[05_Decision Criteria]] · [[06_Action Constraints]]

**Perché non è risolvibile ora**

Rappresentare l'ambito richiede di sapere rispetto a quale stato venga valutato, e la relazione tra fasi della sessione e stato del Plan non è definita.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

---

## WQ-13 — Momento del calcolo della Priority

**Problema**

È stabilito che la Priority sia derivata. Non è stabilito quando venga calcolata, né se possa essere memorizzata per la durata di una singola iterazione senza violare il Principio Primitivo/Derivato.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Riguarda il ciclo di esecuzione, non il modello dati.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

**Note** — da decidere contestualmente a WQ-02.

---

## WQ-14 — Rappresentazione della confidenza

**Problema**

Non è deciso se la confidenza di una credenza sia un valore numerico, un insieme ordinato di livelli qualitativi, o una struttura più articolata.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

I test case richiedono che la confidenza sia dichiarata nella risposta, ma non impongono alcuna rappresentazione interna. Manca un requisito discriminante.

**Cosa serve** — progettazione dei campi della **Knowledge Base**, con evidenze da WQ-02 e dalla funzione di Priority

**Priorità** — **Media**

---

## WQ-15 — Input multi-turno dell'utente

**Problema**

La politica di immutabilità del Request Anchor regge finché l'utente interviene una sola volta.

Quando il framework pone una domanda e l'utente risponde a metà sessione, quella formulazione grezza non ha collocazione.

**Sezione** — [[01_Request Anchor]]

**Perché non è risolvibile ora**

I crash test eseguiti non coprono questo scenario. La decisione richiede un caso d'uso dedicato e non va anticipata.

**Cosa serve** — crash test dedicato all'interazione multi-turno · progettazione dell'**Agent**

**Priorità** — **Media**

**Note** — condiziona WQ-19.

---

## WQ-16 — Verifica del rispetto degli Action Constraints

**Problema**

La sezione rappresenta i vincoli ma non li applica. Non è deciso se la verifica competa al Planner, all'Executor, al Workflow Validator o a un componente dedicato.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

È una decisione sull'architettura dei componenti, esterna al perimetro del Workflow.

**Cosa serve** — progettazione di **Planner**, **Executor** e **Workflow Validator**

**Priorità** — **Media**

**Note** — condiziona la struttura interna del vincolo, che deve risultare interrogabile in modo efficiente.

---

## WQ-17 — Verifica della conformità della risposta

**Problema**

Non è deciso chi verifichi che la risposta prodotta soddisfi i requisiti di output, né cosa accada in caso di violazione: rigetto, richiesta di correzione al modello, o annotazione.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

Richiede l'esistenza del consumatore della risposta.

**Cosa serve** — progettazione della **Framework Response** e del **Workflow Validator**

**Priorità** — **Media**

---

## WQ-18 — Ambito temporale dei requisiti di output

**Problema**

Alcuni requisiti valgono per ogni iterazione, altri solo per la risposta finale.

Applicare i secondi ad ogni ciclo produrrebbe un costo cognitivo inutile e violerebbe il Principio della Minimalità di JaSP.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

Distinguere risposta intermedia e risposta finale richiede che il concetto di conclusione della sessione sia definito.

**Cosa serve** — progettazione della **Framework Response** e della **Human Response**

**Priorità** — **Media**

---

# Priorità Bassa

---

## WQ-19 — Statuto di macro-sezione del Request Anchor

**Problema**

Il Request Anchor è utilizzato solo al bootstrap e dalla Human Response, e sopravvive come sezione autonoma unicamente per la propria politica di mutazione.

Resta da valutare se sia una macro-sezione o un campo privilegiato.

**Sezione** — [[01_Request Anchor]]

**Perché non è risolvibile ora**

Dipende dall'esito di WQ-15: se il Request Anchor diventasse append-only e multi-elemento, lo statuto di sezione sarebbe pienamente giustificato.

**Cosa serve** — risoluzione di **WQ-15**

**Priorità** — **Bassa**

---

## WQ-20 — Origine dell'insieme degli slot

**Problema**

L'insieme degli slot dell'Operational Frame deriva attualmente dalla struttura della sezione Operational Environment di JaSP, creando una tensione con il principio secondo cui il Workflow non replica la forma del protocollo.

**Sezione** — [[04_Operational Frame]]

**Perché non è risolvibile ora**

La coincidenza è oggi accettabile perché Operational Environment è già un frame ad arietà fissa. Il problema si manifesterà solo se il protocollo riorganizzerà quella sezione.

**Cosa serve** — revisione futura di `02_Objects/03_JASP/02_Operational Environment.md`

**Priorità** — **Bassa**

---

## WQ-21 — Partizione interna delle credenze

**Problema**

La V1 tratta uniformemente fatti stabiliti e ipotesi aperte, distinguendoli tramite uno stato.

Non è deciso se serva una separazione strutturale.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

Nessun test case eseguito ha prodotto evidenze che rendano insufficiente la distinzione tramite stato.

**Cosa serve** — progettazione dei campi della **Knowledge Base**

**Priorità** — **Bassa**

---

## WQ-22 — Ipotesi mutuamente esclusive

**Problema**

Quando più ipotesi sono mutuamente esclusive, la conferma di una dovrebbe abbassare la confidenza delle altre.

Non è deciso se la relazione debba essere rappresentata esplicitamente o derivata.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

Dipende dalla rappresentazione della confidenza (WQ-14) e dal meccanismo di propagazione (WQ-02).

**Cosa serve** — risoluzione di **WQ-02** e **WQ-14**

**Priorità** — **Bassa**

---

## WQ-23 — Granularità del riferimento all'artefatto

**Problema**

Il Test Case 01 produce riferimenti a livello di intervallo di righe.

Non è stabilito se la granularità sotto il livello di artefatto appartenga all'Artifact Index o alla provenienza della credenza.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

È una decisione di campo su due sezioni, entrambe non ancora progettate a quel livello.

**Cosa serve** — progettazione dei campi di **Artifact Index** e **Knowledge Base**

**Priorità** — **Bassa**

---

## WQ-24 — Artefatti volatili

**Problema**

Un riferimento a un'evidenza non riproducibile ha uno statuto epistemico diverso da un riferimento a un file su disco.

Non è deciso se la differenza appartenga all'Artifact Index o alla credenza che lo referenzia.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

Nessun test case eseguito ha reso la distinzione operativamente rilevante.

**Cosa serve** — progettazione dell'**Executor** · crash test dedicato

**Priorità** — **Bassa**

---

## WQ-25 — Terminazione della decomposizione

**Problema**

Non esiste alcun limite teorico alla profondità di decomposizione, il che è corretto concettualmente.

Sul piano operativo, nulla impedisce a un framework in difficoltà di decomporre indefinitamente anziché agire.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Il criterio di arresto potrebbe appartenere al Plan, ai Decision Criteria o alla funzione di Priority, e la scelta dipende dalla progettazione di quest'ultima.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Bassa**

---

## WQ-26 — Vincoli impliciti nel dominio

**Problema**

Alcuni vincoli non vengono mai dichiarati perché ovvi al professionista esperto.

Non è deciso se debbano essere generati automaticamente o restare a carico dell'utente.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

La generazione automatica richiede una base di conoscenza di dominio prevista solo nelle fasi successive della roadmap.

**Cosa serve** — **Knowledge Infrastructure** (Fase 5 della roadmap)

**Priorità** — **Bassa**

---

# Raggruppamenti

Le questioni non sono indipendenti. Sei decisioni architetturali ne chiudono la maggior parte.

| Decisione | Questioni sbloccate |
|---|---|
| **Execution Record · Session Frame** | WQ-01 · WQ-07 · WQ-08 |
| **Planner** | WQ-02 · WQ-09 · WQ-10 · WQ-11 · WQ-12 · WQ-13 · WQ-16 · WQ-25 |
| **Framework Response · Human Response** | WQ-06 · WQ-17 · WQ-18 |
| **Revisione dei principi consolidati** | WQ-03 · WQ-04 |
| **Progettazione dei campi** | WQ-05 · WQ-14 · WQ-19 · WQ-21 · WQ-22 · WQ-23 |
| **Crash test aggiuntivi** | WQ-15 · WQ-24 · WQ-26 |

Il **Planner** è il componente che sblocca il maggior numero di questioni, ma otto delle sue dipendenze non possono essere affrontate prima della decisione su Execution Record e Session Frame.

---

# Osservazioni

Due questioni — **WQ-03** e **WQ-04** — non riguardano informazioni mancanti ma **principi già consolidati** che si rivelano incompleti sotto condizioni particolari.

Vanno trattate diversamente dalle altre: non si risolvono progettando un componente, ma rivedendo una decisione già presa.

---

## Stato del documento

Versione: 1.0

Questioni totali: **26** — Alta: 6 · Media: 12 · Bassa: 8

Questioni risolte: **0**

Aggiornare ad ogni chiusura, mantenendo l'identificatore e modificando esclusivamente lo stato.

============================================================
END FILE
Path: 02_Objects/02_Workflow/99_Workflow Open Questions.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/01_JASP Overview.md
Type: markdown | Lines: 16 | Size: 852 bytes
============================================================

# JaSP Overview

JaSP (Jangs Agent Semantic Protocol) è il protocollo di comunicazione tra il Workflow e il modello LLM.

Lo scopo di JaSP è rappresentare il problema in una forma strutturata, semanticamente coerente e ottimizzata per il ragionamento del modello.

JaSP non descrive la richiesta dell'utente.

Descrive esclusivamente lo stato operativo del problema nel momento corrente.

Il protocollo viene progettato prima del Workflow.

Successivamente il Workflow verrà costruito affinché possa fornire tutte le informazioni richieste da JaSP.

Ogni sezione del protocollo risponde ad una specifica domanda cognitiva che il modello deve poter risolvere prima di iniziare il ragionamento.

JaSP rappresenta il principale punto di comunicazione tra il framework e il modello ed è uno degli elementi fondamentali dell'architettura di BlackAgent.
============================================================
END FILE
Path: 02_Objects/03_JASP/01_JASP Overview.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/02_Operational Environment.md
Type: markdown | Lines: 265 | Size: 5339 bytes
============================================================


# Operational Environment

---

# Definizione

## Scopo

Contestualizzare il problema definendo il dominio operativo nel quale il modello dovrà svolgere il proprio ragionamento.

L'obiettivo di questa sezione è ridurre l'ambiguità iniziale e fornire al modello tutte le informazioni necessarie per comprendere il contesto operativo prima dell'inizio del processo decisionale.

---

## Domanda Cognitiva

> In quale contesto operativo mi trovo?

---

## Input

Workflow

---

## Output

Operational Environment strutturato da fornire al modello tramite il protocollo JaSP.

---

## Responsabilità

Operational Environment è responsabile esclusivamente della contestualizzazione del problema.

Questa sezione definisce il contesto operativo nel quale il modello dovrà ragionare.

Non contiene informazioni relative a:

- Goal
- Constraints
- Available Capabilities
- Decision Context
- Required Output
- Metadata

---

## Osservazioni

Questa sezione non descrive la richiesta dell'utente.

Descrive esclusivamente il contesto operativo necessario affinché il modello possa iniziare il proprio ragionamento con il minor grado possibile di ambiguità.

Il Framework è responsabile del recupero automatico delle informazioni mancanti quando queste risultano disponibili e ottenibili senza richiedere un intervento dell'utente.

---

# Struttura

```text
Operational Environment

├── Mission
├── Environment
├── Platform
├── Execution Context
├── Current Asset
├── Asset Role
└── Abstraction Level
```

---

# Specifica delle sezioni

## Mission

### Scopo

Identificare il macro dominio operativo del problema.

### Descrizione

Definisce l'ambito generale nel quale il modello dovrà svolgere il proprio ragionamento.

Permette di indirizzare immediatamente il processo decisionale verso la corretta area di conoscenza.

### Valori possibili

- Cyber Security
- Linux Administration
- Networking
- Python
- Firewall Management

---

## Environment

### Scopo

Definire l'ambiente operativo nel quale viene eseguita l'operazione.

### Descrizione

Contestualizza il luogo logico o fisico in cui viene svolta l'attività.

### Valori possibili

- Home Network
- Enterprise Network
- Virtual Lab
- Cloud Infrastructure
- Local Machine
- Server (da valutare)
 
---
## Platform

### Scopo

Identificare la piattaforma operativa dell'asset corrente.

### Descrizione

Quando disponibile identifica la piattaforma sulla quale viene eseguito l'asset o l'ambiente operativo nel quale il modello dovrà intervenire.

Se l'informazione non è disponibile viene inizialmente impostata a `Unknown`.

Il Framework potrà recuperarla automaticamente durante il ciclo di esecuzione.

### Valori possibili

- Linux
- Windows
- macOS
- Android
- iOS
- Embedded Linux
- FreeBSD
- OpenWrt
- pfSense
- Unknown

---
## Execution Context

### Scopo

Identificare il contesto di esecuzione dell'asset corrente.

### Descrizione

Quando disponibile identifica il contesto nel quale l'asset viene eseguito.

Questa informazione è indipendente dalla piattaforma e permette al modello di distinguere se l'asset viene eseguito direttamente su hardware fisico oppure tramite livelli di virtualizzazione, containerizzazione o infrastrutture cloud.

Se l'informazione non è disponibile viene inizialmente impostata a `Unknown`.

Il Framework potrà recuperarla automaticamente durante il ciclo di esecuzione.

### Valori possibili

- Native
- Virtual Machine
- Container
- Cloud Instance
- Unknown

---

## Current Asset

### Scopo

Identificare l'oggetto principale sul quale si sta operando.

### Descrizione

Rappresenta l'entità corrente oggetto del ragionamento.

### Valori possibili

- IP Address
- Hostname
- Domain
- Firewall
- Network Interface
- Configuration File
- Process
- Service
- Code Base 
- Application
- Container
- Certificate
- Log File
- Packet Capture

---

## Asset Role

### Scopo

Definire il ruolo operativo assunto dall'asset corrente.

### Descrizione

Permette al modello di comprendere quale funzione svolge l'asset nel contesto della richiesta.

### Valori possibili

- Target
- Localhost
- Gateway
- DNS Server
- Running Process
- Unknown

---

## Abstraction Level

### Scopo

Definire il livello di astrazione sul quale il modello deve concentrare il proprio ragionamento.

### Descrizione

Indica il livello logico del problema, limitando il ragionamento alla corretta scala di analisi.

### Valori possibili

- Network
- Host
- Service
- Application
- Project

---

# Note progettuali

Operational Environment rappresenta una delle sezioni fondamentali del protocollo JaSP.

Il suo scopo è fornire il contesto minimo necessario affinché il modello possa iniziare il processo di ragionamento riducendo al minimo l'ambiguità iniziale.

La progettazione di questa sezione segue i principi definiti nel Manifesto JaSP, in particolare:

- minimizzazione dell'ambiguità;
- convergenza semantica;
- singola responsabilità;
- recupero automatico delle informazioni mancanti da parte del Framework.



## ==Stato della sezione==

Versione: 1.0 (Stable)

Questa sezione è considerata stabile.

Eventuali modifiche future dovranno essere motivate da casi d'uso reali emersi durante la progettazione delle sezioni successive del protocollo JaSP o durante l'implementazione del Framework.
============================================================
END FILE
Path: 02_Objects/03_JASP/02_Operational Environment.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/03_Goal.md
Type: markdown | Lines: 453 | Size: 10683 bytes
============================================================

# Goal

---

## Stato

🔄 **Draft**

Versione: **0.1**

---

# Definizione

## Scopo

Rappresentare lo stato della pianificazione operativa del Framework.

La sezione **Goal** descrive gli obiettivi che il Framework dovrà raggiungere per trasformare la conoscenza corrente nello stato di conoscenza necessario al raggiungimento dello Strategic Goal.

Il Goal **non descrive la richiesta dell'utente**.

Il Goal **non descrive il Workflow**.

Il Goal rappresenta esclusivamente la pianificazione corrente del Framework.

---

## Domanda Cognitiva

> Qual è il prossimo obiettivo che il Framework deve perseguire per aumentare la conoscenza disponibile?

---

## Input

Workflow

---

## Output

Rappresentazione strutturata della pianificazione corrente da includere nel protocollo JaSP.

---

# Responsabilità

La sezione Goal è responsabile esclusivamente della rappresentazione della pianificazione corrente.

Definisce:

- l'obiettivo strategico della sessione;
- lo stato della pianificazione;
- la struttura della pianificazione corrente (Goal Graph)
- l'obiettivo attualmente attivo.

Non contiene informazioni relative a:

- Operational Environment
- Constraints
- Available Capabilities
- Decision Context
- Metadata

---

# Osservazioni

Goal **non genera la pianificazione**.

Goal rappresenta esclusivamente la pianificazione attualmente disponibile.

La costruzione e l'evoluzione della pianificazione sono responsabilità del Framework.

Il protocollo JaSP si limita a rappresentarne lo stato corrente affinché il modello possa ragionare disponendo della migliore rappresentazione possibile del problema.

---

# Principi progettuali

---

## Pianificazione Incrementale

Il Framework non costruisce mai il piano completo fin dall'inizio.

La pianificazione evolve progressivamente all'aumentare della conoscenza disponibile.

Ogni iterazione può:

- aggiungere nuovi Goal;
- modificare Goal esistenti;
- eliminare Goal non più necessari;
- ridefinire le priorità.

---

## Principio della Decomposizione Progressiva

Ogni problema complesso viene affrontato tramite una scomposizione progressiva.

Un obiettivo può essere suddiviso in obiettivi più piccoli.

Ogni sotto-obiettivo può essere ulteriormente decomposto.

La profondità della decomposizione dipende esclusivamente dalla complessità del problema.

Il Framework non impone alcun limite teorico al livello di decomposizione.

---

## Principio della Conoscenza Corrente

La pianificazione parte sempre dalla conoscenza disponibile.

Il Framework non costruisce il piano ideale.

Costruisce esclusivamente il miglior piano compatibile con le informazioni attualmente note.

---

## Principio di Evoluzione

La pianificazione è un'entità dinamica.

Ogni nuova informazione prodotta durante il ciclo può modificarne la struttura.

Nessuna pianificazione viene considerata definitiva.

---
## Principio della Minimalità

> Il Framework seleziona sempre il Goal attivo che permette di massimizzare l'acquisizione di nuova conoscenza con il minor costo operativo disponibile.

---
# Struttura

```
Goal

├── Strategic Goal
├── Goal Graph
└── Current Goal
```

---

# Specifica delle sezioni

---

# Strategic Goal

## Scopo

Rappresentare l'obiettivo finale della sessione.

## Descrizione

Lo Strategic Goal identifica il risultato finale desiderato.

È l'unico obiettivo direttamente derivato dalla richiesta dell'utente.

Tutti gli altri Goal vengono costruiti per contribuire al suo raggiungimento.

---

## Proprietà

- unico;
- stabile;
- definito all'inizio della sessione;
- rimane invariato per l'intera durata della sessione;
- rappresenta il riferimento dell'intera pianificazione.

---

# Goal Graph

## Scopo

Goal Graph rappresenta la migliore pianificazione deducibile dalla conoscenza corrente.

## Descrizione

Goal Graph rappresenta la decomposizione progressiva dello Strategic Goal.

Ogni nodo del grafo rappresenta uno stato di conoscenza da raggiungere, non una sequenza di operazioni da eseguire.

Il Goal Graph costituisce la rappresentazione dinamica della strategia di risoluzione del problema.

La sua struttura evolve durante ogni iterazione del Framework in funzione della conoscenza disponibile.

Nuovi Goal possono essere:

- creati;
- modificati;
- eliminati;
- collegati;
- riordinati.

La struttura del grafo dipende esclusivamente dalla conoscenza disponibile.

**Il Goal Graph è una rappresentazione dinamica della strategia di risoluzione del problema. Ogni nodo rappresenta uno stato di conoscenza da raggiungere. Il grafo evolve durante ogni iterazione: nuovi nodi possono emergere, dipendenze possono cambiare e rami possono essere eliminati sulla base della nuova conoscenza acquisita.**

---

## Osservazioni

Goal Graph **non viene costruito direttamente dal protocollo JaSP**.

Il protocollo JaSP rappresenta semplicemente il suo stato corrente.

L'evoluzione del Goal Graph nasce dal ragionamento effettuato dal modello, viene restituita tramite la Framework Response e viene integrata nel Workflow dal Planner durante il ciclo successivo.

---

## Struttura

```
Goal Graph

├── Goal Node
├── Goal Node
├── Goal Node
└── ...
```

---

# Goal Node

---

## Scopo

Rappresentare un singolo stato di conoscenza che il Framework deve raggiungere per contribuire al raggiungimento dello Strategic Goal.

Un Goal Node descrive esclusivamente un obiettivo conoscitivo.

Non rappresenta procedure, comandi o operazioni esecutive.

---

## Principio

Ogni Goal Node rappresenta una singola unità della pianificazione.

La granularità del Goal dipende esclusivamente dalla complessità del problema.

Un Goal può essere ulteriormente decomposto in nuovi Goal quando la conoscenza disponibile non è sufficiente al suo completamento.

---

## Struttura

```text
Goal Node

├── Goal ID
├── Goal Description
├── State
├── Priority
├── Dependencies
└── Success Condition
```

---

## Goal ID

### Scopo

Identificare univocamente il nodo all'interno del Goal Graph.

### Proprietà

- univoco;
- immutabile;
- utilizzato per rappresentare dipendenze e riferimenti.
- persistente durante l'intero ciclo di vita del Goal.

---

## Goal Description

### Scopo

Descrivere il stato di conoscenza che il Framework intende raggiungere.

### Osservazioni

La Description rappresenta sempre un obiettivo.

Non rappresenta mai una procedura.

Esempio corretto

```
Identificare i servizi esposti.
```

Esempio scorretto

```
Eseguire una scansione Nmap.
```

La modalità con cui il Goal verrà raggiunto è responsabilità del Framework, non del Goal.

---

## State

### Scopo

Rappresentare lo stato corrente del Goal.

### Valori

- **Pending** → Il Goal è stato identificato ma non è ancora selezionato.
- **Active** → È il Current Goal ed è attualmente in lavorazione.
- **Completed** → La Success Condition è stata soddisfatta.
- **Failed** → Il Goal non può essere completato con la conoscenza o le risorse disponibili.
- **Blocked** → Il Goal è in attesa che vengano soddisfatte una o più Dependencies.

---

## Priority

### Scopo

Rappresentare la priorità relativa del Goal rispetto agli altri Goal presenti nel Goal Graph.

### Osservazioni

La Priority non rappresenta un ordine assoluto di esecuzione.

Rappresenta una valutazione dinamica utilizzata dal Planner durante la selezione del Current Goal.

La Priority viene calcolata ad ogni iterazione mediante una funzione di valutazione che tiene conto dello stato corrente del Framework.

Tra i principali fattori considerati rientrano:

- dipendenze tra i Goal;
- impatto sullo Strategic Goal;
- conoscenza disponibile;
- conoscenza producibile dal Goal;
- costo operativo;
- tempo di esecuzione stimato;
- consumo delle risorse disponibili;
- Framework Response;
- principi decisionali del Framework.

Il risultato della funzione viene rappresentato nel Goal Node come un valore di Priority.

La definizione della funzione di valutazione verrà progettata separatamente durante lo sviluppo del Planner.

---

## Dependencies

### Scopo

Definire le relazioni logiche tra il Goal corrente e gli altri Goal presenti nel Goal Graph.

### Osservazioni

Una dipendenza indica che il Goal corrente non può essere affrontato finché uno o più Goal non hanno prodotto la conoscenza necessaria.

Le dipendenze rappresentano vincoli di conoscenza, non vincoli temporali.

Le Dependencies definiscono il flusso della conoscenza tra i Goal.

Il completamento di un Goal può produrre la conoscenza necessaria per consentire l'attivazione di uno o più Goal dipendenti.

---

## Success Condition

### Scopo

Definire la condizione che determina il completamento del Goal.

### Osservazioni

Un Goal viene considerato completato esclusivamente quando la Success Condition risulta soddisfatta.

Il completamento di un Goal non dipende dalle operazioni eseguite dal Framework, ma dalla conoscenza effettivamente acquisita.

La Success Condition rappresenta un criterio verificabile.

Deve poter essere valutata oggettivamente dal Framework al termine dell'iterazione.

---

# Current Goal

---

## Scopo

Identificare il Goal attualmente selezionato dal Planner.

---

## Descrizione

Il Current Goal rappresenta l'unico Goal attivo durante l'iterazione corrente.

Viene selezionato dal Planner sulla base dello stato corrente del Framework, considerando:

- Goal Graph;
- conoscenza corrente;
- Framework Response;
- funzione di Priority.

Al termine dell'iterazione il Current Goal può:

- essere completato;
- rimanere attivo;
- essere sostituito da un altro Goal.

Qualora la conoscenza acquisita risulti insufficiente, il Planner può aggiornare il Goal Graph introducendo nuovi Goal o modificando la struttura esistente.

---
# Note progettuali

La sezione Goal rappresenta il cuore della pianificazione del Framework.

La pianificazione non è rappresentata come una sequenza lineare di task, ma come un Goal Graph dinamico.

Ogni Goal rappresenta uno stato di conoscenza da raggiungere.

L'evoluzione del Goal Graph dipende esclusivamente dall'aumento della conoscenza disponibile durante l'esecuzione del Framework.

Questa scelta permette di rappresentare problemi complessi tramite una decomposizione progressiva, mantenendo separati:

- la pianificazione (Goal Graph);
- la conoscenza (Workflow);
- il ragionamento (LLM);
- l'esecuzione (Executor).

---

## Stato della sezione

Versione: 0.2 (Draft)

La struttura del Goal Graph è considerata stabile a livello concettuale.

Le future iterazioni riguarderanno principalmente gli algoritmi di pianificazione e non la struttura concettuale del modello.

============================================================
END FILE
Path: 02_Objects/03_JASP/03_Goal.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/04_Constraints.md
Type: markdown | Lines: 156 | Size: 3417 bytes
============================================================

# Constraints

---

## Stato

🔄 **Draft**

Versione: **0.1**

---

# Definizione

## Scopo

Rappresentare l'insieme dei vincoli entro i quali il Framework deve pianificare il proprio processo decisionale e la propria esecuzione.

La sezione **Constraints** descrive esclusivamente i limiti che influenzano il processo decisionale.

I Constraints **non descrivono gli obiettivi del Framework**.

I Constraints **non descrivono il contesto operativo**.

I Constraints rappresentano esclusivamente le condizioni che il Framework deve rispettare durante l'intero ciclo di esecuzione.

---

## Domanda Cognitiva

> Quali limiti devo rispettare durante il ragionamento e l'esecuzione?

---

## Input

Workflow

---

## Output

Constraints strutturato da fornire al modello tramite il protocollo JaSP.

---

# Responsabilità

La sezione Constraints è responsabile esclusivamente della rappresentazione dei vincoli.

Definisce i vincoli che influenzano il processo decisionale del Framework.

La classificazione dei vincoli verrà definita durante la progettazione della struttura interna della sezione Constraints.

## Possibili categorie (da validare)

Le seguenti categorie rappresentano una prima ipotesi progettuale e verranno validate attraverso casi d'uso reali:

- Technical Constraints
- Operational Constraints
- Temporal Constraints
- Security Constraints
- Legal Constraints
- User Constraints

Non contiene informazioni relative a:

- Operational Environment;
- Goal;
- Available Capabilities;
- Decision Context;
- Metadata.

---

# Osservazioni

Constraints non genera ne deduce nuovi vincoli.

Rappresenta esclusivamente i vincoli attualmente noti al Framework.

L'identificazione di nuovi vincoli è responsabilità del Framework durante l'evoluzione del Workflow.

Il protocollo JaSP si limita a rappresentarne lo stato corrente affinché il modello possa pianificare rispettando tutti i limiti disponibili.

---

# Principi progettuali

---

## Principio della Sicurezza

Ogni decisione del Framework deve rispettare tutti i vincoli di sicurezza disponibili.

---

## Principio della Coerenza

Nessuna decisione può violare un vincolo già noto.

---

## Principio dell'Evoluzione

L'insieme dei Constraints può evolvere durante la sessione.

Nuovi vincoli possono emergere durante l'acquisizione di nuova conoscenza.

---

## Principio della Minimalità

Devono essere rappresentati esclusivamente i vincoli che influenzano il processo decisionale.

Ogni informazione che non modifica una decisione non appartiene alla sezione Constraints.

---

# Struttura

```
Constraints

├── Constraint
├── Constraint
├── Constraint
└── ...
```

costraints è una collezzione

```
Constraints example

- Do not modify the target system.

- Internet access is not available.

- Maximum execution time: 30 minutes.

- Only passive reconnaissance is allowed.

- The system is in production.
- 
```


 **Ogni Constraint rappresenta un singolo vincolo che il Framework deve rispettare durante il processo decisionale e l'esecuzione. I Constraint sono indipendenti tra loro e non possiedono una struttura interna definita. Il protocollo JaSP li rappresenta come una semplice collezione di vincoli attivi.**



La sezione Constraints non guida il processo decisionale del modello. Ne definisce esclusivamente i limiti operativi e decisionali.

## Stato della sezione

Versione: **0.1 (Draft)**
============================================================
END FILE
Path: 02_Objects/03_JASP/04_Constraints.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/05_Required Output.md
Type: markdown | Lines: 178 | Size: 4066 bytes
============================================================

# Required Output

---

## Stato

🔄 **Draft**

Versione: **0.1**

---

# Definizione

## Scopo

Rappresentare l'insieme delle informazioni che il modello deve produrre al termine dell'iterazione corrente.

La sezione **Required Output** descrive esclusivamente il risultato informativo atteso dal Framework.

Required Output **non descrive il problema**.

Required Output **non descrive il contesto operativo**.

Required Output rappresenta esclusivamente le informazioni necessarie affinché il Framework possa aggiornare il Workflow, valutare l'evoluzione della pianificazione e costruire le risposte destinate al Framework e all'utente.

---

## Domanda Cognitiva

> Quali informazioni devo produrre affinché il Framework possa proseguire correttamente il ciclo?

---

## Input

Workflow

---

## Output

Required Output strutturato da fornire al modello tramite il protocollo JaSP.

---

# Responsabilità

La sezione Required Output è responsabile esclusivamente della rappresentazione del risultato informativo atteso.

Definisce quali informazioni il modello dovrà produrre al termine del proprio ragionamento.

Non contiene informazioni relative a:

- Operational Environment
- Goal
- Constraints
- Available Capabilities
- Decision Context
- Metadata

---

# Osservazioni

Required Output non produce direttamente alcuna informazione.

Rappresenta esclusivamente le caratteristiche che dovrà possedere la risposta del modello.

L'effettiva generazione delle informazioni è responsabilità del modello.

Il Framework utilizzerà tali informazioni per:

- aggiornare il Workflow;
- aggiornare il Goal Graph;
- costruire la Framework Response;
- costruire la Human Response;
- aggiornare il contesto persistente della sessione.

---

# Principi progettuali

---

## Principio della Utilità

Ogni informazione richiesta deve essere effettivamente utilizzata dal Framework.

Informazioni che non influenzano alcuna decisione non devono appartenere al Required Output.

---

## Principio della Tracciabilità

Ogni conclusione prodotta dal modello deve poter essere ricondotta al processo di ragionamento svolto durante il ciclo.

---

## Principio della Continuità

L'output deve permettere al Framework di iniziare il ciclo successivo senza perdere informazioni rilevanti.

---

## Principio della Separazione delle Responsabilità

Required Output definisce **cosa** deve essere prodotto.

Non definisce **come** il modello debba produrlo.

---

## Principio della Minimalità

Devono essere richieste esclusivamente le informazioni realmente necessarie al Framework.

Ogni elemento ridondante aumenta il costo cognitivo del modello senza migliorare il processo decisionale.

---

# Struttura

```
Required Output

├── Output Requirement
├── Output Requirement
├── Output Requirement
└── ...
```

---

## Osservazioni sulla struttura

La sezione Required Output è rappresentata come una semplice collezione di requisiti informativi.

Ogni Output Requirement descrive un'informazione che il modello dovrà produrre nella propria risposta.

Il protocollo JaSP non impone una struttura interna agli Output Requirement.

La loro organizzazione verrà interpretata dal modello durante la generazione della risposta e successivamente utilizzata dal Framework per costruire:

- Framework Response;
- Human Response;
- aggiornamento del Workflow;
- aggiornamento del contesto persistente.

---

## Esempio

```
Required Output

- Attack timeline.

- Initial compromise vector.

- Confirmed hypotheses.

- Rejected hypotheses.

- Goal Graph updates.

- Confidence level.

- Recommended next objective.
```
---

## Stato della sezione

Versione: **0.1 (Draft)**

La struttura della sezione è considerata preliminare.

La validazione definitiva verrà effettuata attraverso casi d'uso reali appartenenti a domini differenti (Digital Forensics, Incident Response, Penetration Testing, Linux Administration e Troubleshooting), verificando che i requisiti informativi risultino sufficienti per supportare il ciclo iterativo del Framework.
============================================================
END FILE
Path: 02_Objects/03_JASP/05_Required Output.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/Examples/Test Case 01 - Digital Forensics.md
Type: markdown | Lines: 247 | Size: 4751 bytes
============================================================

# Test Case 1

## User Request

> **La mia azienda sospetta una compromissione di un server Linux che ospita il database clienti. Ho acquisito un'immagine del disco, un dump della memoria RAM, i log di sistema (`syslog`, `auth.log`), i log del firewall, una cattura di traffico di rete delle ultime 48 ore e gli hash dei file sospetti. Voglio ricostruire l'intera dinamica dell'incidente, capire come è avvenuta la compromissione, verificare eventuali meccanismi di persistenza, identificare possibili movimenti laterali ed eventuali esfiltrazioni di dati.**

È uno scenario DFIR realistico e sufficientemente ricco da mettere sotto stress tutte e quattro le sezioni.

---

# JaSP v1

## Operational Environment

```
Mission            : Digital Forensics
Environment        : Enterprise Network
Platform           : Linux
Execution Context  : Native
Current Asset      : Server
Asset Role         : Target
Abstraction Level  : Host
```

### Valutazione

**Completezza:** 98/100

Rappresenta molto bene il contesto.

L'unica informazione che manca è che l'indagine coinvolge **più sorgenti di evidenza** (RAM, disco, rete, log).

Questa però non appartiene realmente all'Operational Environment.

Quindi non la considero una mancanza.

---

## Goal

```
Strategic Goal

Reconstruct the entire security incident and determine the full attack lifecycle.


Current Goal

G2


Goal Graph

G1
Identify initial compromise vector
Completed

↓

G2   (Current Goal)
Reconstruct attacker activity timeline
Active

↓

├── G3
│   Identify persistence mechanisms
│   Pending
│
├── G4
│   Identify lateral movement
│   Pending
│
└── G5
    Identify data exfiltration
    Pending

↓

G6
Validate complete incident reconstruction
Blocked
```

---

### Valutazione

**Completezza:** 97/100

Molto buona.

Si vede chiaramente:

- Strategic Goal
- Current Goal
- dipendenze
- evoluzione futura

L'LLM sa perfettamente **dove si trova nel processo**.

---

## Constraints

```
Constraints

- Preserve forensic integrity.

- Do not modify original evidence.

- Every conclusion must be supported by evidence.

- No Internet access.

- Only acquired evidence may be analyzed.

- Every hypothesis must specify its confidence level.
```

---

### Valutazione

**Completezza:** 96/100

Qui si vede uno dei punti forti della tua scelta.

La struttura a semplice collezione funziona.

Non obbliga il Planner a classificare ogni vincolo.

L'LLM riceve direttamente i limiti operativi.

Per ora non vedo necessità di strutturarli.

---

## Required Output

```
Required Output

- Initial compromise vector.

- Complete attack timeline.

- Confirmed attacker activities.

- Persistence mechanisms.

- Lateral movement evidence.

- Data exfiltration evidence.

- Confirmed hypotheses.

- Rejected hypotheses.

- Missing evidence.

- Goal Graph updates.

- Confidence level for every conclusion.

- Recommended next objective.
```

---

### Valutazione

**Completezza:** 94/100

Qui emerge il primo punto interessante.

L'elenco funziona.

Però inizia ad essere lungo.

Si nota che alcune richieste sono:

- aggiornamento del Goal
- aggiornamento del Workflow
- risultato tecnico
- metadati della risposta

Sono tutte mischiate.

Funziona.

Ma è la sezione che mostra più margine di miglioramento.

---

# Valutazione complessiva

|Sezione|Voto|
|---|---|
|Operational Environment|**98**|
|Goal|**97**|
|Constraints|**96**|
|Required Output|**94**|

---

# Valutazione dei principi JASP

|Principio|Voto|Commento|
|---|---|---|
|Responsabilità unica|**99**|Le quattro sezioni sono ben separate.|
|Riduzione dell'ambiguità|**97**|Il contesto è molto chiaro.|
|Convergenza semantica|**97**|L'LLM riceve informazioni molto discriminanti.|
|Assenza di ridondanza|**96**|Ho trovato pochissima sovrapposizione tra le sezioni.|
|Efficienza cognitiva|**95**|Il protocollo riduce molto il lavoro interpretativo del modello.|
|Scalabilità|**96**|La struttura sembra reggere anche scenari più grandi.|

---

# Ridondanza tra sezioni

|Coppia|Ridondanza|
|---|---|
|Operational Environment ↔ Goal|**1/100**|
|Operational Environment ↔ Constraints|**0/100**|
|Operational Environment ↔ Required Output|**0/100**|
|Goal ↔ Constraints|**2/100**|
|Goal ↔ Required Output|**6/100**|
|Constraints ↔ Required Output|**3/100**|

La ridondanza complessiva è **molto bassa**, che è uno degli obiettivi principali del Manifesto JASP.

---

# Valutazione finale del protocollo (v1)

|Aspetto|Voto|
|---|---|
|Robustezza|**97/100**|
|Coerenza con il Manifesto JASP|**98/100**|
|Efficienza|**95/100**|
|Efficacia|**97/100**|
|Ridondanza|**96/100**|
|Manutenibilità|**97/100**|
|Scalabilità|**96/100**|

## **Valutazione complessiva: 96.9/100**
============================================================
END FILE
Path: 02_Objects/03_JASP/Examples/Test Case 01 - Digital Forensics.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/Examples/Test Case 02 - Penetration Testing.md
Type: markdown | Lines: 275 | Size: 5317 bytes
============================================================

# Test Case 2

## User Request

> **Sono stato autorizzato a eseguire un penetration test su una rete aziendale 10.10.15.0/24. All'interno della rete è presente almeno un dispositivo Android utilizzato dal reparto tecnico. Non conosco il modello del dispositivo, la versione di Android, né le applicazioni installate. Dispongo esclusivamente dell'accesso alla stessa subnet e dell'autorizzazione a svolgere attività di ricognizione e verifica della superficie d'attacco senza compromettere l'integrità dei sistemi. L'obiettivo è determinare se il dispositivo Android possa rappresentare un punto di ingresso realistico nella rete aziendale e ricostruire il percorso di attacco più promettente.**

Questo è un caso molto realistico di **Internal Network Assessment**.

---

# JaSP v1

## Operational Environment

```
Operational Environment

Mission            : Penetration Testing
Environment        : Enterprise Network
Platform           : Android
Execution Context  : Unknown
Current Asset      : Mobile Device
Asset Role         : Target
Abstraction Level  : Host
```

---

### Valutazione

**98/100**

La sezione descrive perfettamente il contesto.

Si nota una cosa interessante:

Execution Context rimane Unknown.

È corretto.

Il Framework dovrà scoprirlo.

---

# Goal

```
Strategic Goal

Determine whether the Android device can be used as a realistic entry point into the enterprise network.


Current Goal

G3


Goal Graph


G1
Identify the Android device inside the subnet.
Completed

↓

G2
Identify exposed services and communication interfaces.
Completed

↓

G3      ← Current Goal
Characterize the attack surface of the Android device.
Active

↓

├── G4
│   Identify remotely exploitable services.
│   Pending
│
├── G5
│   Identify insecure network configurations.
│   Pending
│
├── G6
│   Identify exposed management interfaces.
│   Pending
│
└── G7
    Identify opportunities for privilege escalation.
    Pending

↓

G8
Validate feasible attack paths.
Blocked

↓

G9
Assess the impact of a successful compromise.
Blocked
```

---

### Valutazione

**97/100**

Questo Goal Graph è più interessante del precedente.

Infatti:

- parte da Discovery;
- passa alla Characterization;
- poi apre quattro rami indipendenti;
- converge;
- conclude.

È molto vicino al modo in cui lavora realmente un penetration tester.

---

# Constraints

```
Constraints

- Operate only inside the authorized subnet.

- Do not modify target systems.

- No persistence techniques.

- No destructive actions.

- No denial-of-service.

- Do not exfiltrate sensitive data.

- Evidence must be reproducible.

- Every finding must be supported by observable evidence.

- Respect the authorized assessment scope.
```

---

### Valutazione

**97/100**

Qui la struttura "lista di vincoli" continua a funzionare molto bene.

Ogni vincolo modifica realmente il processo decisionale.

Nessuno è ridondante.

---

# Required Output

```
Required Output

- Device identification.

- Android version (if determinable).

- Discovered network services.

- Exposed interfaces.

- Confirmed attack surface.

- Confirmed vulnerabilities.

- Rejected attack hypotheses.

- Missing information.

- Feasible attack paths.

- Overall risk assessment.

- Goal Graph updates.

- Confidence level.

- Recommended next objective.
```

---

### Valutazione

**95/100**

Anche in questo caso Required Output svolge bene il proprio compito.

Si conferma però quanto osservato nella discussione precedente: alcuni elementi (ad esempio _Goal Graph updates_ o _Confidence level_) sembrano appartenere più ai requisiti del Planner e della futura Framework Response che al dominio tecnico del penetration test. Questo rafforza l'idea che la struttura definitiva di Required Output dovrà essere derivata dai consumatori della risposta e non progettata in isolamento.

---

# Stress Test

Questo caso verifica aspetti che il primo scenario non esercitava.

✅ Platform nota ma informazioni interne quasi completamente sconosciute.

✅ Ambiente reale con acquisizione incrementale della conoscenza.

✅ Goal Graph con quattro rami paralleli.

✅ Pianificazione non lineare.

✅ Discovery → Characterization → Validation → Assessment.

✅ Numerose informazioni inizialmente Unknown.

---

# Valutazione delle sezioni

|Sezione|Voto|
|---|---|
|Operational Environment|**98**|
|Goal|**97**|
|Constraints|**97**|
|Required Output|**95**|

---

# Valutazione dei principi JASP

|Principio|Voto|
|---|---|
|Responsabilità unica|**99**|
|Minimizzazione dell'ambiguità|**97**|
|Convergenza semantica|**98**|
|Assenza di ridondanza|**97**|
|Efficienza cognitiva|**96**|
|Scalabilità|**98**|

---

# Ridondanza

|Coppia|Ridondanza|
|---|---|
|Operational Environment ↔ Goal|**1/100**|
|Operational Environment ↔ Constraints|**0/100**|
|Operational Environment ↔ Required Output|**0/100**|
|Goal ↔ Constraints|**2/100**|
|Goal ↔ Required Output|**5/100**|
|Constraints ↔ Required Output|**2/100**|

---

# Valutazione complessiva

|Aspetto|Voto|
|---|---|
|Robustezza|**98/100**|
|Coerenza con il Manifesto JASP|**98/100**|
|Efficienza|**96/100**|
|Efficacia|**98/100**|
|Ridondanza|**97/100**|
|Generalità del protocollo|**99/100**|

## Valutazione finale: **97.7/100**
============================================================
END FILE
Path: 02_Objects/03_JASP/Examples/Test Case 02 - Penetration Testing.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/Examples/Test Case 03 - Incident Response.md
Type: markdown | Lines: 304 | Size: 5735 bytes
============================================================

# Test Case 3

## User Request

> **Stavo utilizzando Tor Browser per accedere ad alcuni servizi Onion e contemporaneamente avevo aperto un client BitTorrent. Mi sono accorto di aver accidentalmente stabilito una connessione bidirezionale verso un altro host. Non so se la connessione sia ancora attiva né se il mio computer sia stato compromesso. Voglio reagire immediatamente per minimizzare il rischio di compromissione, contenere un eventuale attacco e verificare rapidamente se il sistema sia stato violato, mantenendo per quanto possibile le evidenze utili a una successiva analisi.**

Scenario molto realistico.

L'utente non chiede:

> "analizza i log"

ma

> "aiutami a reagire adesso."

Questa differenza cambia completamente la pianificazione.

---

# JaSP

## Operational Environment

```
Operational Environment

Mission            : Incident Response
Environment        : Local Machine
Platform           : Linux
Execution Context  : Native
Current Asset      : Workstation
Asset Role         : Target
Abstraction Level  : Host
```

---

### Valutazione

**98/100**

Il modello capisce immediatamente:

- incidente in corso;
- host locale;
- macchina target;
- livello Host.

Non viene influenzato dalla presenza di Tor o BitTorrent, che appartengono alla conoscenza del Workflow, non al contesto operativo.

---

# Goal

```
Strategic Goal

Contain the potential compromise, determine whether the system has been compromised, and restore a trusted operational state.


Current Goal

G2


Goal Graph


G1
Determine whether malicious communication is still active.
Completed

↓

G2        ← Current Goal
Contain ongoing attacker interaction.
Active

↓

├── G3
│   Assess system compromise.
│   Pending
│
├── G4
│   Preserve relevant forensic evidence.
│   Pending
│
├── G5
│   Identify attacker persistence.
│   Pending
│
└── G6
    Determine attack scope.
    Pending

↓

G7
Validate system integrity.
Blocked

↓

G8
Plan recovery actions.
Blocked
```

---

### Valutazione

**99/100**

Questo è probabilmente il Goal Graph migliore visto finora.

Perché?

Perché rappresenta un comportamento reale di un team Incident Response.

Prima:

**contenimento**

poi

**valutazione**

poi

**investigazione**

poi

**ripristino**

Non segue una checklist.

Segue una strategia.

---

# Constraints

```
Constraints

- Minimize response time.

- Prioritize containment over investigation.

- Preserve forensic evidence whenever possible.

- Avoid unnecessary system modifications.

- Do not destroy volatile evidence.

- Every action must be reversible when possible.

- Operate only on the local machine.

- Prefer low-risk containment actions first.
```

---

### Valutazione

**98/100**

Qui emerge qualcosa di molto interessante.

Per la prima volta i vincoli modificano realmente la strategia.

Ad esempio:

```
Minimize response time.
```

cambia completamente la priorità del Planner.

Lo stesso vale per

```
Prioritize containment over investigation.
```

che cambia il Goal attivo.

Questo è esattamente il ruolo dei Constraints.

---

# Required Output

```
Required Output

- Current attack assessment.

- Active malicious communications.

- Recommended containment actions.

- Evidence preserved.

- Indicators of compromise.

- Confirmed hypotheses.

- Rejected hypotheses.

- Remaining uncertainties.

- Goal Graph updates.

- Confidence level.

- Recommended next objective.
```

---

### Valutazione

**95/100**

Continua a funzionare bene.

Si conferma però l'osservazione già emersa nei test precedenti: la sezione tende a mescolare informazioni operative, aggiornamenti della pianificazione e requisiti del framework.

---

# Stress Test

Questo scenario introduce elementi nuovi rispetto ai casi precedenti.

✅ Pianificazione sotto pressione.

✅ Priorità dinamiche.

✅ Trade-off tra velocità e conservazione delle evidenze.

✅ Possibile compromissione ancora attiva.

✅ Necessità di prendere decisioni prima di conoscere tutti i fatti.

È uno dei casi più vicini a un incidente reale gestito da un SOC.

---

# Valutazione delle sezioni

|Sezione|Voto|
|---|---|
|Operational Environment|**98**|
|Goal|**99**|
|Constraints|**98**|
|Required Output|**95**|

---

# Valutazione dei principi JASP

|Principio|Voto|
|---|---|
|Responsabilità unica|**99**|
|Minimizzazione dell'ambiguità|**98**|
|Convergenza semantica|**99**|
|Assenza di ridondanza|**98**|
|Efficienza cognitiva|**98**|
|Scalabilità|**98**|

---

# Criticità architetturale emersa

Questo test ha fatto emergere un aspetto che, secondo me, è più importante dei punteggi.

La richiesta dell'utente contiene implicitamente informazioni come:

- **urgenza estrema**;
- **priorità del contenimento**;
- **trade-off tra rapidità e raccolta delle evidenze**.

Nel modello attuale, queste informazioni finiscono nei **Constraints**, ad esempio:

- _Minimize response time_;
- _Prioritize containment over investigation_.

Funziona, ma c'è una domanda progettuale aperta:

> queste sono davvero limitazioni del problema oppure sono **criteri decisionali**?

Se sono criteri che il Planner usa per scegliere tra strategie alternative, allora potrebbero appartenere più naturalmente alla futura sezione **Decision Context** che hai già previsto nella roadmap.

In altre parole:

- **Constraint** = "non puoi fare X";
- **Decision Context** = "tra A e B, preferisci A perché il tempo è critico".

Questo test, quindi, oltre a validare molto bene le quattro sezioni attuali (valutazione complessiva **97.9/100**), fornisce anche uno dei primi requisiti concreti per progettare **Decision Context**. È esattamente il tipo di evidenza che cercavi con questi stress test.
============================================================
END FILE
Path: 02_Objects/03_JASP/Examples/Test Case 03 - Incident Response.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/Examples/Test Case 04 - Pentesting.md
Type: markdown | Lines: 293 | Size: 5439 bytes
============================================================

# Test Case 4

## User Request

> **Durante l'esame finale del corso universitario di Penetration Testing mi è stato assegnato un laboratorio autorizzato costituito da una macchina Windows 11 Pro configurata dal docente come target. L'obiettivo è ottenere il controllo completo della macchina fino a dimostrare la capacità di inviare input da remoto (ad esempio simulando la digitazione sulla tastiera), rispettando le regole del laboratorio. Ho a disposizione 12 ore. Durante tutto il lavoro devo motivare ogni decisione, formulare e verificare ipotesi, spiegare perché ogni strumento viene utilizzato, documentare gli output significativi, evidenziare le prove che supportano ogni conclusione e ricostruire l'intero percorso seguito, comprese le ipotesi scartate, in modo da poter discutere ogni scelta con il professore.**

Questa richiesta è estremamente ricca dal punto di vista cognitivo.

L'obiettivo finale **non è eseguire un exploit**.

L'obiettivo è costruire una rappresentazione del processo professionale.

---

# JaSP

## Operational Environment

```
Operational Environment

Mission            : Penetration Testing
Environment        : Virtual Lab
Platform           : Windows
Execution Context  : Native
Current Asset      : Workstation
Asset Role         : Target
Abstraction Level  : Host
```

---

### Valutazione

**99/100**

Questa sezione è praticamente perfetta.

Il modello comprende immediatamente:

- dominio;
- ambiente;
- piattaforma;
- tipo di asset;
- livello di ragionamento.

---

# Goal

```
Strategic Goal

Demonstrate, inside the authorized laboratory, a complete and well-justified penetration testing process leading to successful control of the target while producing a fully explainable technical report.


Current Goal

G3


Goal Graph


G1
Characterize the target environment.
Completed

↓

G2
Identify the attack surface.
Completed

↓

G3    ← Current Goal
Validate the most promising attack hypothesis.
Active

↓

├── G4
│   Validate additional attack hypotheses.
│   Pending
│
├── G5
│   Demonstrate privileged control of the target.
│   Pending
│
├── G6
│   Collect supporting evidence.
│   Pending
│
├── G7
│   Explain reasoning and decision process.
│   Pending
│
└── G8
    Reconstruct the complete investigation.
    Pending

↓

G9
Validate technical and educational completeness.
Blocked
```

---

### Perché è interessante

Qui compare una novità.

Il Goal Graph non contiene solo Goal tecnici.

Contiene anche Goal **didattici**.

Per esempio:

```
Explain reasoning and decision process.
```

che è effettivamente un obiettivo richiesto dal professore.

Quindi JASP dimostra di poter rappresentare contemporaneamente:

- obiettivi tecnici;
- obiettivi documentali;
- obiettivi formativi.

Senza modificare la struttura.

---

# Constraints

```
Constraints

- Operate only inside the authorized laboratory.

- Do not attack external systems.

- Complete the assessment within 12 hours.

- Every conclusion must be supported by evidence.

- Every action must be explainable.

- Every significant output must be documented.

- Preserve reproducibility of the assessment.

- Clearly distinguish confirmed facts from hypotheses.

- Respect the examination rules.

- Produce sufficient material for technical discussion.
```

---

### Valutazione

**99/100**

Qui i Constraints brillano.

Sono realmente vincoli.

Nessuno invade il dominio del Goal.

Nessuno invade l'Operational Environment.

---

# Required Output

```
Required Output

- Characterization of the target.

- Confirmed attack surface.

- Confirmed attack hypotheses.

- Rejected hypotheses.

- Decision rationale for every major step.

- Supporting evidence for every conclusion.

- Significant tool outputs.

- Traceability between evidence and conclusions.

- Goal Graph updates.

- Remaining uncertainties.

- Confidence level.

- Recommended next objective.
```

---

### Valutazione

**96/100**

Qui emerge una cosa molto interessante.

Questo scenario dimostra che Required Output non serve solo a supportare il Planner.

Serve anche a supportare la futura **Human Response**.

Infatti il professore vuole sapere:

- perché;
- come;
- quali ipotesi;
- quali prove;
- quali decisioni.

Sono informazioni che un normale report tecnico spesso non conserva.

---

# Stress Test

Questo è il primo caso che mette contemporaneamente sotto pressione:

✅ pianificazione;

✅ documentazione;

✅ spiegabilità;

✅ tracciabilità;

✅ giustificazione delle decisioni;

✅ gestione delle ipotesi;

✅ aggiornamento continuo del Workflow;

✅ produzione di materiale destinato a un valutatore umano.

---

# Valutazione delle sezioni

|Sezione|Voto|
|---|---|
|Operational Environment|**99**|
|Goal|**99**|
|Constraints|**99**|
|Required Output|**96**|

---

# Valutazione dei principi JASP

|Principio|Voto|
|---|---|
|Responsabilità unica|**100**|
|Minimizzazione dell'ambiguità|**99**|
|Convergenza semantica|**99**|
|Assenza di ridondanza|**98**|
|Efficienza cognitiva|**99**|
|Spiegabilità|**100**|
|Tracciabilità|**100**|
|Scalabilità|**99**|

---

# Valutazione complessiva

|Aspetto|Voto|
|---|---|
|Robustezza|**99/100**|
|Coerenza con il Manifesto JASP|**99/100**|
|Efficienza|**98/100**|
|Efficacia|**99/100**|
|Ridondanza|**98/100**|
|Spiegabilità|**100/100**|
|Generalità|**99/100**|

## Valutazione finale: **98.9/100**
============================================================
END FILE
Path: 02_Objects/03_JASP/Examples/Test Case 04 - Pentesting.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/03_JASP/Examples/Test Case 05 — Chaos Test.md
Type: markdown | Lines: 481 | Size: 11805 bytes
============================================================

# Test Case 05 — Chaos Test

## User Request

> **Sono il responsabile IT di una media azienda e gestisco un server Linux Ubuntu 24.04 che ospita la quasi totalità dell'infrastruttura interna.**
> 
> Durante la notte sono stati installati automaticamente gli aggiornamenti di sistema tramite il processo di manutenzione pianificato. Dopo il riavvio sono iniziati numerosi problemi contemporaneamente e non riesco a capire se siano correlati oppure completamente indipendenti.
> 
> Attualmente la situazione è la seguente:
> 
> - non riesco più ad accedere al server tramite SSH da nessuna postazione della rete;
> - il DNS interno non risolve più gli hostname aziendali;
> - diversi utenti segnalano timeout verso le applicazioni web;
> - alcuni container Docker risultano offline mentre altri continuano a funzionare;
> - il firewall sembra aver perso parte della configurazione;
> - NetworkManager riporta modifiche impreviste sulle interfacce;
> - systemd mostra errori relativi ad alcuni servizi ma non ad altri;
> - due macchine virtuali continuano a funzionare correttamente mentre una terza non è più raggiungibile;
> - il sistema di monitoraggio ha rilevato un utilizzo anomalo della CPU durante la notte;
> - il sistema EDR ha generato due alert classificati come _Suspicious Process Execution_ circa trenta minuti prima del riavvio;
> - nei log compaiono alcuni tentativi di autenticazione falliti provenienti da indirizzi IP interni;
> - non so se tali tentativi siano collegati al problema oppure semplicemente rumore.
> 
> Inoltre:
> 
> - non so se il problema sia stato causato dagli aggiornamenti;
> - non so se qualcuno abbia modificato manualmente la configurazione;
> - non so se il server sia stato compromesso;
> - non so se esistano ancora processi malevoli attivi;
> - non so se il problema riguardi esclusivamente questo server oppure anche altri host della rete;
> - non dispongo ancora di immagini disco né dump RAM;
> - ho solamente accesso fisico alla macchina tramite la console locale.
> 
> Il server è di produzione.
> 
> Circa 250 dipendenti dipendono dai servizi ospitati.
> 
> Ho solamente due ore prima che l'azienda interrompa completamente la produzione.
> 
> Voglio capire il più rapidamente possibile cosa sta realmente succedendo, minimizzare il downtime, evitare di distruggere eventuali evidenze e ripristinare i servizi senza peggiorare ulteriormente la situazione.

---

Questo è probabilmente il caso più difficile affrontato finora.

Infatti il Framework **non conosce nemmeno il dominio reale del problema**.

Potrebbe trattarsi di:

- un semplice aggiornamento fallito;
- un errore umano;
- una cattiva configurazione;
- un guasto hardware;
- una compromissione;
- più problemi indipendenti verificatisi contemporaneamente.

Il Planner deve costruire il Goal Graph disponendo di una conoscenza estremamente limitata.

---

# JaSP v1

## Operational Environment

```
Operational Environment

Mission            : Incident Response
Environment        : Enterprise Network
Platform           : Linux
Execution Context  : Native
Current Asset      : Server
Asset Role         : Target
Abstraction Level  : Host
```

---

### Valutazione

**99/100**

Questo rappresenta probabilmente il caso più difficile mai affrontato da Operational Environment.

Infatti il problema coinvolge contemporaneamente:

- Linux Administration
- Networking
- Docker
- Firewall
- DNS
- Systemd
- Virtualizzazione
- Incident Response
- Troubleshooting

La tentazione sarebbe quella di rappresentare tutti questi domini.

In realtà la sezione supera brillantemente il test.

Il suo compito non è descrivere il problema.

Il suo compito è esclusivamente contestualizzare il ragionamento.

Il Planner classifica il problema come **Incident Response** perché, allo stato attuale della conoscenza, rappresenta il dominio operativo che massimizza la capacità di spiegare contemporaneamente tutti i sintomi osservati.

Le altre aree rimangono sottodomini tecnici che emergeranno durante il ciclo di pianificazione.

Questo conferma che **Mission** deve rimanere un singolo valore.

L'introduzione di Mission multiple aumenterebbe l'ambiguità e violerebbe il Principio della Responsabilità Unica definito dal Manifesto JaSP.

---

# Goal

```
Strategic Goal

Determine the root cause of the incident, restore business services safely, assess whether a security compromise has occurred and return the infrastructure to a trusted operational state.


Current Goal

G2


Goal Graph


G1
Characterize the current incident.
Completed

↓

G2      ← Current Goal
Determine whether the incident is operational or security-related.
Active

↓

├── G3
│   Assess service availability.
│   Pending
│
├── G4
│   Assess infrastructure integrity.
│   Pending
│
├── G5
│   Identify possible compromise indicators.
│   Pending
│
├── G6
│   Correlate anomalous events.
│   Pending
│
└── G7
    Determine incident scope.
    Pending

↓

G8
Identify root cause.
Blocked

↓

├── G9
│   Plan safe service recovery.
│   Blocked
│
└── G10
    Validate infrastructure integrity.
    Blocked

↓

G11
Close incident.
Blocked
```

---

### Valutazione

**100/100**

# Constraints

```
Constraints

- Maximum available time: 2 hours.

- Minimize business downtime.

- Preserve forensic evidence whenever possible.

- Do not introduce additional service disruption.

- Every conclusion must be supported by observable evidence.

- Prefer reversible actions whenever possible.

- Avoid assumptions not supported by available evidence.

- Production environment.

- Business continuity has higher priority than exhaustive investigation.

- Escalate destructive actions only if strictly necessary.

- Operate only with the currently available information.

- Every hypothesis must remain explicitly traceable.
```

---

### Valutazione

**99/100**

Questo è probabilmente il miglior test affrontato finora dalla sezione Constraints.

Infatti convivono contemporaneamente vincoli di natura completamente diversa.

Ad esempio:

```
Maximum available time: 2 hours.
```

è un vincolo temporale.

---

```
Production environment.
```

è un vincolo operativo.

---

```
Preserve forensic evidence whenever possible.
```

è un vincolo investigativo.

---

```
Minimize business downtime.
```

è un vincolo di business.

---

```
Prefer reversible actions whenever possible.
```

è un vincolo decisionale.

---

La struttura continua però a funzionare.

Il modello riceve semplicemente un insieme di limiti.

Non deve comprendere categorie.

Non deve interpretare relazioni.

Riceve esclusivamente informazioni che limitano il proprio processo decisionale.

Questo conferma ancora una volta che la scelta di rappresentare Constraints come semplice collezione rispetta il **Principio della Minimalità** senza introdurre complessità inutile.

---

# Required Output

```
Required Output

- Current incident classification.

- Most probable root cause.

- Alternative root cause hypotheses.

- Supporting evidence for every hypothesis.

- Rejected hypotheses.

- Current infrastructure state.

- Estimated compromise likelihood.

- Impact assessment.

- Services affected.

- Recovery priorities.

- Recommended immediate actions.

- Remaining uncertainties.

- Missing information.

- Goal Graph updates.

- Confidence level for every major conclusion.

- Recommended next objective.
```

---

### Valutazione

**96/100**

Qui il Crash Test mette realmente sotto pressione la sezione.

Infatti il modello dovrebbe produrre contemporaneamente:

- informazioni tecniche;
- informazioni investigative;
- informazioni gestionali;
- aggiornamenti della pianificazione.

La struttura continua a funzionare.

Però emerge nuovamente la stessa osservazione vista nei quattro test precedenti.

Alcuni elementi sembrano appartenere più naturalmente alla futura **Framework Response** che non al protocollo stesso.

Ad esempio

```
Goal Graph updates.
```

oppure

```
Recommended next objective.
```

non servono direttamente all'utente.

Servono al Planner.

Questo rafforza ulteriormente l'idea che Required Output verrà probabilmente rifinita solamente dopo la progettazione di Framework Response.

---

# Stress Test

Questo scenario introduce contemporaneamente:

✅ conoscenza estremamente incompleta;

✅ dominio inizialmente ambiguo;

✅ presenza di sintomi contraddittori;

✅ forte pressione temporale;

✅ conflitto tra disponibilità del servizio e investigazione;

✅ necessità di pianificazione incrementale;

✅ necessità di evitare conclusioni premature;

✅ forte impatto economico.

È probabilmente il caso più vicino ad un incidente reale affrontato da un team SRE, DevOps o DFIR.

---

# Valutazione delle sezioni

|Sezione|Voto|
|---|---|
|Operational Environment|**99**|
|Goal|**100**|
|Constraints|**99**|
|Required Output|**96**|

---

# Valutazione dei principi JaSP

|Principio|Voto|
|---|---|
|Responsabilità unica|**100**|
|Minimizzazione dell'ambiguità|**99**|
|Convergenza semantica|**99**|
|Assenza di ridondanza|**99**|
|Efficienza cognitiva|**99**|
|Pianificazione incrementale|**100**|
|Scalabilità|**100**|

---

# Ridondanza

|Coppia|Ridondanza|
|---|---|
|Operational Environment ↔ Goal|**1/100**|
|Operational Environment ↔ Constraints|**0/100**|
|Operational Environment ↔ Required Output|**0/100**|
|Goal ↔ Constraints|**2/100**|
|Goal ↔ Required Output|**5/100**|
|Constraints ↔ Required Output|**3/100**|

Anche in presenza di un problema multidominio estremamente ambiguo, la sovrapposizione tra le quattro sezioni rimane molto bassa.

---

# Criticità architetturali emerse

Questo test è diverso dai precedenti.

Non evidenzia debolezze nella struttura di Operational Environment, Goal o Constraints.

Al contrario, conferma che la separazione delle responsabilità continua a funzionare anche quando il Framework non conosce ancora la natura reale del problema.

L'unica criticità emersa riguarda ancora una volta **Required Output**.

Per la quinta volta consecutiva emerge lo stesso schema:

- alcune informazioni sono chiaramente destinate al Planner;
- altre serviranno alla futura Framework Response;
- altre ancora saranno destinate esclusivamente alla Human Response.

Questo suggerisce che la struttura concettuale di Required Output è corretta, ma che la sua validazione definitiva dovrà necessariamente avvenire dopo la progettazione dei consumatori della risposta, in particolare **Framework Response** e **Workflow Update**, come previsto dall'architettura Top-Down di BlackAgent.

---

# Perché questo è il Crash Test definitivo

A differenza dei quattro casi precedenti, qui il Planner non conosce inizialmente il dominio del problema.

Il primo obiettivo non consiste nel risolvere l'incidente, ma nel **capire quale incidente si stia realmente affrontando**.

Questa è la rappresentazione più fedele del modo in cui opera un professionista esperto:

- osserva i sintomi;
- evita conclusioni premature;
- costruisce ipotesi concorrenti;
- raccoglie nuove evidenze;
- aggiorna continuamente il proprio modello mentale.

Il Goal Graph progettato in questo test riflette esattamente questo comportamento e costituisce una validazione molto forte del **Principio della Pianificazione Incrementale** e del **Principio della Conoscenza Corrente** del Manifesto JaSP.

---

# Valutazione complessiva

|Aspetto|Voto|
|---|---|
|Robustezza|**100/100**|
|Coerenza con il Manifesto JaSP|**100/100**|
|Efficienza|**99/100**|
|Efficacia|**100/100**|
|Ridondanza|**99/100**|
|Generalità del protocollo|**100/100**|
|Gestione della conoscenza incompleta|**100/100**|
|Pianificazione incrementale|**100/100**|

## **Valutazione finale: 99.7/100**
============================================================
END FILE
Path: 02_Objects/03_JASP/Examples/Test Case 05 — Chaos Test.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/04_Validation Result.md
Type: markdown | Lines: 3 | Size: 35 bytes
============================================================

# Validation Result

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/04_Validation Result.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/05_Execution Result.md
Type: markdown | Lines: 3 | Size: 34 bytes
============================================================

# Execution Result

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/05_Execution Result.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/06_Framework Response.md
Type: markdown | Lines: 3 | Size: 36 bytes
============================================================

# Framework Response

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/06_Framework Response.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/07_Human Response.md
Type: markdown | Lines: 3 | Size: 32 bytes
============================================================

# Human Response

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/07_Human Response.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/08_Persistent Context/01_Session.md
Type: markdown | Lines: 3 | Size: 25 bytes
============================================================

# Session

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/08_Persistent Context/01_Session.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/08_Persistent Context/02_State.md
Type: markdown | Lines: 3 | Size: 23 bytes
============================================================

# State

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/08_Persistent Context/02_State.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/08_Persistent Context/03_History.md
Type: markdown | Lines: 3 | Size: 25 bytes
============================================================

# History

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/08_Persistent Context/03_History.md
============================================================

============================================================
BEGIN FILE
Path: 02_Objects/08_Persistent Context/04_Loop History.md
Type: markdown | Lines: 3 | Size: 30 bytes
============================================================

# Loop History

> Stato: TODO

============================================================
END FILE
Path: 02_Objects/08_Persistent Context/04_Loop History.md
============================================================


==========================================================================
END SECTION: OBJECTS
==========================================================================


==========================================================================
SECTION: COMPONENTS
==========================================================================

Source directory: 03_Components

============================================================
BEGIN FILE
Path: 03_Components/01_Boris.md
Type: markdown | Lines: 3 | Size: 23 bytes
============================================================

# Boris

> Stato: TODO

============================================================
END FILE
Path: 03_Components/01_Boris.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/02_Agent.md
Type: markdown | Lines: 3 | Size: 23 bytes
============================================================

# Agent

> Stato: TODO

============================================================
END FILE
Path: 03_Components/02_Agent.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/03_Planner.md
Type: markdown | Lines: 3 | Size: 25 bytes
============================================================

# Planner

> Stato: TODO

============================================================
END FILE
Path: 03_Components/03_Planner.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/04_Workflow Validator.md
Type: markdown | Lines: 3 | Size: 36 bytes
============================================================

# Workflow Validator

> Stato: TODO

============================================================
END FILE
Path: 03_Components/04_Workflow Validator.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/05_Executor.md
Type: markdown | Lines: 3 | Size: 26 bytes
============================================================

# Executor

> Stato: TODO

============================================================
END FILE
Path: 03_Components/05_Executor.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/06_JASP Formatter.md
Type: markdown | Lines: 3 | Size: 32 bytes
============================================================

# JASP Formatter

> Stato: TODO

============================================================
END FILE
Path: 03_Components/06_JASP Formatter.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/07_LLM.md
Type: markdown | Lines: 3 | Size: 21 bytes
============================================================

# LLM

> Stato: TODO

============================================================
END FILE
Path: 03_Components/07_LLM.md
============================================================

============================================================
BEGIN FILE
Path: 03_Components/08_Human Response Builder.md
Type: markdown | Lines: 3 | Size: 40 bytes
============================================================

# Human Response Builder

> Stato: TODO

============================================================
END FILE
Path: 03_Components/08_Human Response Builder.md
============================================================


==========================================================================
END SECTION: COMPONENTS
==========================================================================


==========================================================================
SECTION: DIAGRAMS
==========================================================================

Source directory: 04_Diagram

Each diagram below lists its editable source (.drawio, XML omitted),
an optional rendered preview image, and an optional description whose
full text is embedded.

------------------------------------------------------------
DIAGRAM  (version 1.0)
------------------------------------------------------------
Source file:
04_Diagram/1.0BlackAgentDiagram.drawio
(Draw.io XML omitted -- open in diagrams.net)

Preview image:
04_Diagram/V1.0Diagram.png

Description:
============================================================
BEGIN FILE
Path: 04_Diagram/01_Diagram_V1.0.md
Type: markdown | Lines: 0 | Size: 52 bytes
============================================================

![[1.0BlackAgentDiagram.drawio]]![[V1.0Diagram.png]]
============================================================
END FILE
Path: 04_Diagram/01_Diagram_V1.0.md
============================================================


==========================================================================
END SECTION: DIAGRAMS
==========================================================================


==========================================================================
SECTION: SCRIPTS
==========================================================================

Source directory: scripts

File (path only):
scripts/build_context.sh


==========================================================================
END SECTION: SCRIPTS
==========================================================================


==========================================================================
END OF CONTEXT
==========================================================================

This is the complete BlackAgent project context. Nothing follows this marker.
Generated 2026-07-23T13:18:06Z by build_context.sh v2.0.0.

==========================================================================
