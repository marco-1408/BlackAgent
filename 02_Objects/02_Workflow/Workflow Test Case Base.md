Ho eseguito i tre casi come crash test, non come dimostrazione. Riporto solo ciò che rompe o regge sotto pressione, non la trascrizione completa.

---

## Test Case 01 — Digital Forensics

Dominio read-only, ricco di evidenze. È il caso _facile_ per un modello epistemico: se qualcosa si rompe qui, si rompe ovunque.

**Bootstrap.** Operational Frame si popola quasi interamente dalla Request. Artifact Index registra sei artefatti. Knowledge Base vuota. Plan: Strategic Goal + G1. Constraint Set: sei vincoli.

**Iterazione 1** (G1, vettore di compromissione). Executor analizza `auth.log`. Nasce B1 — _bruteforce SSH riuscito da 203.0.113.45 alle 02:14_ — con provenienza `artifact:auth.log#L4412-4460`, confidenza alta. G1 → Completed, Current Goal → G2.

**Iterazione 2** (G2, timeline). Il modello rileva uno **scostamento di 40 minuti** tra l'orologio dell'host e quello del firewall.

Qui il modello dati regge, e vale la pena dire _perché_: B_skew non è conoscenza sull'incidente, è conoscenza sull'**affidabilità di un artefatto**, e invalida retroattivamente l'interpretazione di ogni credenza derivata dai timestamp. È rappresentabile solo se il support set di una credenza può referenziare **altre credenze**, non solo artefatti. La V0 lo permetteva implicitamente; va reso esplicito, ma non è una rottura.

#### Cosa si rompe

**R1 — L'Artifact Index ha l'origine sbagliata.** Avevo scritto "artefatti prodotti dall'Executor". Qui i sei artefatti sono **forniti dall'utente al bootstrap**. Correzione banale, ma se resta nella spec produce un Artifact Index vuoto nell'intero dominio forense.

**R2 — Il Constraint Set è eterogeneo.** I vincoli del caso sono di due specie incompatibili:

|Vincolo|Chi lo verifica|Quando|
|---|---|---|
|_Do not modify original evidence_|Planner / Executor|**prima** di agire|
|_No Internet access_|Planner / Executor|prima di agire|
|_Every conclusion must be supported by evidence_|proiezione in Required Output|**dopo**, sulla risposta|
|_Every hypothesis must specify its confidence level_|proiezione in Required Output|dopo, sulla risposta|

Sono due contenitori con consumatori diversi e momenti di valutazione diversi. Tenerli insieme è la stessa contaminazione semantica che abbiamo criticato in JASP.

---

## Test Case 03 — Incident Response

**Bootstrap.** Mission = Incident Response. Constraint Set riceve i sette vincoli del caso. Ed è qui che il modello cede.

#### R3 — Falla strutturale: i criteri decisionali non hanno casa

Tre dei sette "vincoli" non vietano nulla:

```
Prioritize containment over investigation
Prefer low-risk containment actions first
Minimize response time
```

Non sono Constraint (non proibiscono), non sono Plan (non sono obiettivi), non sono credenze (non descrivono il mondo). Sono un **ordinamento di preferenza sugli obiettivi**. Nella V0 sono letteralmente senza collocazione.

E questo non è un dettaglio: è il difetto che **invalida una mia decisione precedente**. Ho rimosso la Priority dal Plan perché derivata — correttamente. Ma la funzione di valutazione della Priority prende in input esattamente questi criteri. Se i criteri non stanno nel Workflow, **la Priority non è derivabile dal Workflow**, e ho eliminato un campo derivato senza dare una casa ai suoi input. La V0 è, su questo punto, incoerente con la sua stessa regola primitivo/derivato.

Il tuo Test Case 03 aveva già isolato il fenomeno lato JASP (_Constraint vs Decision Context_). Il crash test mostra che il problema è **a monte**, nel modello dati.

→ **Serve una nuova macro-sezione.**

#### Cosa invece regge: gli effetti collaterali

**Iterazione 2.** Il framework isola l'host dalla rete. Il mondo cambia _per causa nostra_. Temevo servisse una sezione dedicata. Non serve, e la ragione conferma una decisione precedente:

- _lo stato corrente_ del mondo → Knowledge Base, con provenienza `caused` anziché `observed`;
- _l'atto_ "all'iterazione 2 abbiamo isolato eth0" → Execution Record, append-only, sopravvive a un crash;
- _l'obbligo di ripristino_ → derivato: vincolo _"every action must be reversible"_ applicato alle credenze `caused` ancora vere.

Tre domande diverse, tre risposte già disponibili, nessuna duplicazione. La partizione per mutabilità che avevamo scelto paga qui, in modo verificabile. L'unica aggiunta necessaria è la distinzione **observed / caused** nella provenienza.

#### Budget temporale

_Minimize response time_ con 12 ore disponibili (come in TC04): il **budget** è configurazione → Session Frame; il **consumato** è derivabile sommando l'Execution Record. Nessuna sezione nuova. La disciplina primitivo/derivato funziona.

---

## Test Case 05 — Chaos Test

Il caso che doveva validare lo scheletro con Unknown. Lo scheletro regge perfettamente: `Mission: Unknown`, `Platform: Unknown` sono buchi tipizzati su cui il Plan può costruire Goal diagnostici. Le quattro ipotesi concorrenti stanno nella Knowledge Base con stato `open`. Fin qui, tutto come progettato.

#### R4 — Duplicazione reale tra Operational Frame e Knowledge Base

**Iterazione 3.** L'evidenza converge sull'attacco. Il framework aggiorna `Mission: Unknown → Incident Response`.

Ora la stessa affermazione esiste in due punti con **status epistemici diversi**:

- Knowledge Base: `H3 "si tratta di un attacco" — confidenza 0.7, supporto {B4, B7}`
- Operational Frame: `Mission = Incident Response` — valore piatto, senza confidenza

**Iterazione 4.** Emergono evidenze contrarie: H3 scende a 0.2. La Knowledge Base si aggiorna. L'Operational Frame **no** — nessun meccanismo lo collega. Il Workflow è ora internamente incoerente, e l'incoerenza è invisibile a qualunque validatore di schema.

Questa è una violazione di single source of truth **dentro** la source of truth. Ed è strutturale, non accidentale: l'Operational Frame è una proiezione _impegnata e piatta_ di quelle che in realtà sono credenze _graduate_. Lo stesso vale per un Constraint scoperto anziché dichiarato.

---

## Il principio che emerge

I tre casi puntano allo stesso posto. Il Workflow non ha sezioni di tipo diverso: ha **due strati** con status diverso.

**Strato epistemico** — Knowledge Base. Graduato, non-monotono, revisionabile. Contiene ciò che il framework _crede_, con quanta forza e sulla base di cosa.

**Strato impegnato** — Operational Frame, Constraint Set, Plan. Piatto, categorico, azionabile. Contiene ciò su cui il framework _ha deciso di agire_.

> **Principio della Commitment Esplicita**  
> Ogni elemento dello strato impegnato deve referenziare la credenza che lo giustifica. L'impegno è un atto tracciabile, non una copia.

Questo risolve R4 senza toccare la struttura: `Mission` mantiene il puntatore a H3, e un collasso di confidenza in H3 **marca automaticamente lo slot come da rivedere**. Preserva lo scheletro con gli Unknown che avevamo già validato, e chiarisce finalmente perché queste sezioni sono separate: non per tipo di contenuto, ma per **status di impegno**.

Ne emerge anche il criterio di partizione che ho usato senza nominarlo:

> **Principio della Divergenza dei Fallimenti**  
> Due informazioni appartengono a sezioni diverse quando falliscono in modo diverso, non quando parlano di cose diverse.

Una credenza sbagliata si corregge. Un vincolo violato è un danno. Un criterio decisionale mal pesato produce un piano subottimo ma valido. È questo criterio — non il contenuto — che ha generato la scissione del Constraint Set e che giustifica il Plan come sezione autonoma.

---

## Modifiche minime alla V0

|#|Modifica|Origine|
|---|---|---|
|1|**Nuova sezione: Decision Criteria** — ordinamenti di preferenza. Primitiva, revisionabile. Rende la Priority derivabile.|R3|
|2|**Scindere Constraint Set** in _Action Constraints_ e _Output Constraints_|R2, TC04|
|3|**Commitment link** su ogni elemento dello strato impegnato|R4|
|4|**Provenienza: `observed` / `caused`**|TC03|
|5|**Artifact Index: origine estesa** (utente, Executor, modello)|R1|

Nessuna sezione è risultata inutilizzata. Nessuna è ridondante, tranne la sovrapposizione risolta dal punto 3.

**Sulla sezione più debole:** il Request Anchor è usato solo al bootstrap e dalla Human Response. Sopravvive unicamente per la sua politica di mutazione (immutabile) — ma è più un campo con un privilegio che una macro-sezione. Da riconsiderare in V1.

**Sulla decisione più a rischio, che regge:** Required Output resta derivato. TC04 pretende la ricostruzione dell'intero percorso incluse le ipotesi scartate: il _materiale_ è già in Knowledge Base ed Execution Record, il _requisito_ diventa un Output Constraint. La modifica 2 salva la modifica che non ho fatto.