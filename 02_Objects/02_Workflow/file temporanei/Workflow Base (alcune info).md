# Workflow — V1

---

## Stato

🔄 **Draft**

Versione: **1.0**

Sostituisce integralmente: **Workflow V0**

Origine: consolidamento delle evidenze emerse dai crash test su Test Case 01 (Digital Forensics), 03 (Incident Response) e 05 (Chaos Test).

---

## Scopo del documento

Definire la struttura ad alto livello del Workflow di BlackAgent.

Questo documento specifica **esclusivamente le macro-sezioni**: responsabilità, motivazione, politica di mutazione, relazioni e copertura JASP.

Non specifica i campi interni. La progettazione dei campi avverrà una macro-sezione alla volta, nelle revisioni successive.

---

# Parte 1 — Principi consolidati

Questi principi sono stati validati nelle iterazioni precedenti e sono assunti come stabili. La V1 li applica senza rimetterli in discussione.

1. **Single Source of Truth** — ogni informazione ha esattamente una casa autorevole nel framework. SSOT vieta la duplicazione, non la partizione.
    
2. **Modello interno** — il Workflow non è un artefatto di comunicazione. L'LLM di ragionamento riceve esclusivamente JASP.
    
3. **Copertura JASP, non forma JASP** — JASP determina cosa il Workflow deve poter generare, non come deve essere partizionato.
    
4. **Scheletro fisso guidato dagli obblighi JASP** — ogni macro-sezione esiste perché un fabbisogno informativo di JASP la richiede, mai perché un dominio applicativo la suggerisce. Insieme chiuso di sezioni, collezioni interne a cardinalità aperta.
    
5. **Ignoranza tipizzata** — l'assenza di conoscenza è rappresentata esplicitamente (`Unknown`), mai per omissione.
    
6. **Disciplina primitivo/derivato** — nulla di ricalcolabile da altro stato del Workflow viene persistito.
    
7. **Un oggetto, un ciclo di vita** — bootstrap e iterazione sono lo stesso percorso. Nessuno stato V0/V1 dell'istanza. La maturità è un predicato derivato, non un flag.
    
8. **Divergenza dei fallimenti** — due informazioni appartengono a sezioni diverse quando falliscono in modo diverso, non quando parlano di cose diverse.
    
9. **Commitment esplicita** — ogni elemento su cui il framework agisce deve referenziare la credenza che lo giustifica. L'impegno è un atto tracciabile, non una copia.
    

---

# Parte 2 — Architettura a tre strati

La V0 trattava le macro-sezioni come pari. Il crash test su Test Case 05 (R4) ha dimostrato che non lo sono: la stessa affermazione poteva esistere in due sezioni con status epistemici diversi e divergere silenziosamente.

La V1 organizza le macro-sezioni in tre strati con **dipendenza unidirezionale**.

```
STRATO ANCORATO          Request Anchor · Artifact Index
   ↑ referenziato da
STRATO EPISTEMICO        Knowledge Base
   ↑ referenziato da
STRATO IMPEGNATO         Operational Frame · Decision Criteria
                         Action Constraints · Output Constraints · Plan
```

**Strato ancorato** — immutabile o append-only. Non contiene interpretazioni. È il fondamento verificabile della provenienza.

**Strato epistemico** — graduato e non-monotono. Contiene ciò che il framework _crede_, con quanta forza e sulla base di cosa.

**Strato impegnato** — piatto, categorico, azionabile. Contiene ciò su cui il framework _ha deciso di agire_.

### Invariante di stratificazione

> Lo strato impegnato non referenzia mai direttamente lo strato ancorato. Ogni giustificazione passa dalla Knowledge Base.

Questo vale **senza eccezioni**, anche per le informazioni dichiarate esplicitamente dall'utente. Un vincolo dichiarato nella Request non diventa direttamente un Action Constraint: diventa prima una credenza (_"l'utente ha dichiarato X"_, provenienza `request`, confidenza alta ma non certa — il parsing può sbagliare, l'utente può ricordare male), e solo dopo un impegno che la referenzia.

**Conseguenza sul bootstrap.** Ogni ciclo ha la stessa forma: popolare la Knowledge Base, poi impegnare. Il bootstrap non è un percorso speciale — è il primo giro di un percorso unico. Questo rafforza il principio 7 anziché limitarsi a rispettarlo.

---

# Parte 3 — Macro-sezioni

## 1. Request Anchor

**Responsabilità** — custodire la richiesta originale dell'utente nella sua formulazione integrale.

**Perché esiste** — è l'unico ancoraggio all'intento reale. Ogni altra sezione è interpretazione. Quando l'interpretazione iniziale è sbagliata (Test Case 05: il dominio viene riconosciuto solo alla terza iterazione), serve poter re-inferire dall'originale e non da una lettura già distorta.

**Politica di mutazione** — immutabile (write-once al bootstrap).

**Relazioni** — referenziato dalla Knowledge Base come provenienza. Alimenta la Human Response.

**JASP** — nessuna sezione direttamente. JASP non descrive la richiesta dell'utente.

**Esempio (TC01)**

```
Testo integrale della richiesta utente, non normalizzato,
non riassunto, non tradotto.
```

---

## 2. Artifact Index

**Responsabilità** — riferimenti stabili agli artefatti grezzi disponibili al framework. Mai i payload.

**Perché esiste** — senza, il Workflow diventa un data lake; senza riferimenti stabili, la provenienza della Knowledge Base non è verificabile e il vincolo _"ogni conclusione supportata da evidenza"_ non è controllabile dal framework.

**Politica di mutazione** — append-only. Un artefatto registrato non viene mai rimosso né riscritto. I giudizi sulla sua affidabilità non stanno qui: sono credenze e vivono nella Knowledge Base.

**Relazioni** — referenziato dalla Knowledge Base come provenienza.

**JASP** — nessuna sezione direttamente. Sostiene la provenienza epistemica proiettata in JASP.

**Esempio (TC01, bootstrap)**

```
A1  disk image        origine: user
A2  memory dump       origine: user
A3  auth.log          origine: user
A6  network capture   origine: user
```

---

## 3. Knowledge Base

**Responsabilità** — l'insieme aperto delle credenze del framework, ciascuna con provenienza, confidenza, stato di validazione e insieme di supporto. Include le ipotesi con il loro stato: aperte, confermate, ritrattate con motivazione.

**Perché esiste** — è il nucleo epistemico e l'unico luogo dove avviene la revisione non-monotona. Una credenza che cade non sparisce: resta con la sua ritrattazione. Risolve il problema delle ipotesi write-only identificato nell'analisi iniziale e richiesto esplicitamente dal Test Case 04 (ricostruzione dell'intero percorso, ipotesi scartate incluse).

**Politica di mutazione** — revisionabile non-monotona. Operazioni ammesse: aggiunta, aggiornamento di confidenza, ritrattazione con motivazione. **Mai cancellazione.** L'insieme di supporto può referenziare artefatti _e altre credenze_: è ciò che permette a una credenza sull'affidabilità di un artefatto di invalidare retroattivamente le credenze da esso derivate (TC01, clock skew).

**Relazioni** — referenzia lo strato ancorato per la provenienza. È referenziata da **tutto** lo strato impegnato tramite commitment link. È l'unico mediatore tra i due strati esterni.

**JASP** — nessuna sezione direttamente. Giustifica ciò che viene proiettato e fornisce gli Unknown aperti che concorrono al Required Output derivato.

**Esempio (TC01, iterazione 1 → 2)**

```
B1  bruteforce SSH da 203.0.113.45 riuscito alle 02:14
    provenienza: observed · A3#L4412-4460 · confidenza alta

B9  l'orologio dell'host è sfasato di ~40 min rispetto al firewall
    provenienza: inferred · {A3, A5} · confidenza media
    → invalida l'interpretazione temporale di B1
```

---

## 4. Operational Frame

**Responsabilità** — la caratterizzazione corrente della situazione operativa su cui il framework ha deciso di operare.

**Perché esiste** — è un frame tipizzato ad arietà fissa con semantica di slot, e ha una politica di mutazione diversa dai findings: si raffina o si corregge, non cresce. Lo scheletro con slot a `Unknown` è ciò che rende i buchi pianificabili (TC05).

**Politica di mutazione** — revisionabile per sostituzione. Transizioni: `Unknown → valore impegnato`, `valore → valore rivisto`. Ogni slot popolato porta un commitment link. La caduta della credenza referenziata marca lo slot come da rivedere.

**Relazioni** — commitment link verso la Knowledge Base.

**JASP** — **Operational Environment**.

**Esempio (TC05, bootstrap → iterazione 3)**

```
bootstrap        Mission: Unknown
                 Platform: Unknown

iterazione 3     Mission: Incident Response  ← commit su H3 (conf. 0.7)
                 Platform: Linux             ← commit su B4 (conf. alta)
```

---

## 5. Decision Criteria

**Responsabilità** — gli ordinamenti di preferenza che il framework applica quando deve scegliere tra alternative tutte ammissibili.

**Perché esiste** — nel Test Case 03 tre elementi trattati come vincoli non vietano nulla: _prioritize containment over investigation_, _prefer low-risk actions first_, _minimize response time_. Non sono Constraint, non sono Goal, non sono credenze. Nella V0 non avevano collocazione. Sono inoltre gli **input della funzione di Priority**: senza questa sezione, la Priority non è derivabile dal Workflow e la disciplina primitivo/derivato è violata.

**Politica di mutazione** — revisionabile, prevalentemente stabile. Nasce al bootstrap; può essere estesa quando emergono nuove preferenze.

**Relazioni** — commitment link verso la Knowledge Base. Consumata dal Planner insieme al Plan per derivare la Priority.

**JASP** — nessuna sezione dell'attuale protocollo. È il primo requisito concreto della futura sezione **Decision Context**, già prevista nella roadmap e già intercettata dal Test Case 03.

**Esempio (TC03, bootstrap)**

```
DC1  containment ≻ investigation
DC2  azioni a basso rischio ≻ azioni ad alto rischio
DC3  minimizzare il tempo di risposta
```

---

## 6. Action Constraints

**Responsabilità** — i vincoli che limitano ciò che il framework può fare nel mondo.

**Perché esiste** — separato dalla Knowledge Base perché il modo di fallire è diverso: violare un vincolo è un danno, credere una cosa falsa è uno stato epistemico da correggere. Separato dagli Output Constraints per la stessa ragione: questi si verificano **prima** di agire e sono consumati da Planner ed Executor.

**Politica di mutazione** — revisionabile prevalentemente additiva. Un vincolo può essere rilassato solo con un atto esplicito, mai rimosso silenziosamente.

**Relazioni** — commitment link verso la Knowledge Base. Interrogata ad ogni decisione del Planner e ad ogni azione dell'Executor.

**JASP** — **Constraints**.

**Esempio (TC01)**

```
AC1  non modificare le evidenze originali
AC2  nessun accesso a Internet
AC3  analizzare esclusivamente le evidenze acquisite
```

---

## 7. Output Constraints

**Responsabilità** — i vincoli che la risposta prodotta deve soddisfare.

**Perché esiste** — nel Test Case 01 quattro dei sei vincoli non limitano l'azione ma la forma della conclusione (_ogni conclusione supportata da evidenza_, _ogni ipotesi con il proprio livello di confidenza_). Hanno consumatore diverso, momento di valutazione diverso e modo di fallire diverso dagli Action Constraints. Sono inoltre ciò che rende il **Required Output derivabile** anziché persistito.

**Politica di mutazione** — revisionabile additiva, molto stabile. Nasce quasi interamente al bootstrap.

**Relazioni** — commitment link verso la Knowledge Base. Consumata dal JASP Formatter e dal costruttore della Framework Response.

**JASP** — **Required Output** (insieme al Current Goal e agli Unknown aperti).

**Esempio (TC01)**

```
OC1  ogni conclusione deve essere supportata da evidenza
OC2  ogni ipotesi deve dichiarare il livello di confidenza
OC3  le ipotesi scartate devono essere riportate
```

---

## 8. Plan

**Responsabilità** — Strategic Goal, Goal Graph, Current Goal.

**Perché esiste** — rappresenta ciò che il framework ha _adottato_, non ciò che sa. Ha writer unico e invarianti strutturali proprie che nessun'altra sezione condivide.

**Politica di mutazione** — la sezione più volatile. Ogni iterazione può creare, modificare, eliminare, collegare o riordinare nodi. Invarianti da preservare ad ogni scrittura: aciclicità del grafo, Current Goal unico e appartenente al grafo, dipendenze risolvibili. **La Priority non è persistita**: è derivata da Plan + Decision Criteria + Knowledge Base.

**Relazioni** — commitment link verso la Knowledge Base (un Goal esiste perché una credenza lo giustifica). Consuma Decision Criteria per la selezione del Current Goal.

**JASP** — **Goal**.

**Esempio (TC01, iterazione 1 → 2)**

```
Strategic Goal   ricostruire l'intera dinamica dell'incidente

G1  identificare il vettore iniziale        Completed
G2  ricostruire la timeline                 Active ← Current Goal
G3  identificare i meccanismi di persistenza  Pending
G6  validare la ricostruzione completa      Blocked
```

---

# Parte 4 — Modifiche rispetto alla V0

### M1 — Nuova sezione: Decision Criteria

**Problema risolto** — tre criteri decisionali del Test Case 03 non avevano collocazione in nessuna sezione della V0. Conseguenza indiretta più grave: avendo rimosso la Priority dal Plan perché derivata, la V0 aveva eliminato un campo derivato senza dare casa ai suoi input, rendendo la Priority non derivabile dal Workflow.

**Evidenza** — crash test TC03, rilievo R3. Il fenomeno era già stato intercettato lato JASP dal Test Case 03 originale (_Constraint vs Decision Context_); il crash test mostra che l'origine è nel modello dati.

**Perché minima** — è l'unica sezione aggiunta. L'alternativa — riportare la Priority nel Plan come campo persistito — violerebbe la disciplina primitivo/derivato e reintrodurrebbe un problema di invalidazione dentro la source of truth.

### M2 — Scissione del Constraint Set

**Problema risolto** — il Constraint Set della V0 conteneva due specie con consumatori, momenti di valutazione e modi di fallire diversi.

**Evidenza** — crash test TC01, rilievo R2 (quattro vincoli su sei erano vincoli sulla risposta, non sull'azione).

**Perché minima** — un discriminatore di tipo su una sezione unica sarebbe una decisione di campo, non di architettura, e violerebbe il principio 8: i due gruppi falliscono in modo diverso e alimentano sezioni JASP diverse. La scissione è inoltre ciò che permette al Required Output di restare derivato.

### M3 — Commitment link sullo strato impegnato

**Problema risolto** — nella V0 la stessa affermazione poteva esistere come credenza graduata nella Knowledge Base e come valore piatto nell'Operational Frame, senza collegamento. Il crollo della confidenza della credenza non propagava, producendo incoerenza interna invisibile a qualunque validatore di schema.

**Evidenza** — crash test TC05, rilievo R4.

**Perché minima** — non modifica la struttura delle sezioni, non elimina lo scheletro con gli Unknown già validato, non introduce sincronizzazione. Sostituisce una copia con un riferimento.

### M4 — Provenienza `observed` / `caused`

**Problema risolto** — nel Test Case 03 il framework isola l'host dalla rete: il mondo cambia per causa nostra. Senza distinzione, il framework non può derivare quali modifiche siano proprie e quindi soggette all'obbligo di reversibilità.

**Evidenza** — crash test TC03, iterazione 2.

**Perché minima** — evita una sezione dedicata agli effetti collaterali. Lo stato corrente resta nella Knowledge Base, l'atto resta nell'Execution Record, l'obbligo di ripristino resta derivato.

### M5 — Artifact Index: origine estesa

**Problema risolto** — la V0 definiva l'Artifact Index come "artefatti prodotti dall'Executor". Nel Test Case 01 tutti gli artefatti sono forniti dall'utente al bootstrap: la definizione originale avrebbe prodotto un indice vuoto nell'intero dominio forense.

**Evidenza** — crash test TC01, rilievo R1.

**Perché minima** — correzione di definizione, nessun impatto strutturale.

### M6 — Formalizzazione della stratificazione

**Problema risolto** — la V0 non stabiliva alcuna gerarchia tra sezioni, rendendo indeterminato dove una nuova informazione debba entrare.

**Evidenza** — conseguenza diretta di M3. Non è un principio nuovo: è l'invariante che rende M3 applicabile senza eccezioni.

**Perché minima** — non aggiunge sezioni né campi. Rende esplicita una dipendenza che M3 richiedeva comunque.

---

# Parte 5 — Copertura JASP

|Sezione JASP|Alimentata da|Tipo|
|---|---|---|
|Operational Environment|Operational Frame|diretta|
|Goal|Plan|diretta|
|Constraints|Action Constraints|diretta|
|Required Output|Plan (Current Goal) + Knowledge Base (Unknown aperti) + Output Constraints|**derivata**|
|_(futura)_ Decision Context|Decision Criteria|diretta|

Copertura completa. Provenienza epistemica e stato di validazione sono proiettati come annotazioni sugli elementi delle sezioni sopra, non come sezione JASP autonoma.

---

# Parte 6 — Riepilogo

## Modifiche introdotte

|#|Modifica|Origine|
|---|---|---|
|M1|Nuova sezione **Decision Criteria**|TC03 · R3|
|M2|Constraint Set scisso in **Action** / **Output Constraints**|TC01 · R2|
|M3|**Commitment link** sullo strato impegnato|TC05 · R4|
|M4|Provenienza **observed / caused**|TC03|
|M5|Artifact Index: **origine estesa**|TC01 · R1|
|M6|Formalizzazione della **stratificazione**|conseguenza di M3|

Sezioni: 6 → 8. Nessuna sezione della V0 è stata eliminata.

## Decisioni consolidate

- Workflow come single source of truth, modello interno, non destinato all'LLM.
- Scheletro fisso guidato dagli obblighi JASP, con ignoranza tipizzata.
- Partizione per divergenza dei fallimenti e politica di mutazione, non per contenuto.
- Un oggetto, un ciclo di vita. Nessuno stato V0/V1 dell'istanza.
- Disciplina primitivo/derivato: Priority e Required Output restano derivati.
- Tre strati con dipendenza unidirezionale e nessuna scorciatoia.
- `JASP = f(Workflow)`.

## Punti aperti

**1. Confine con Persistent Context.** L'Execution Record e il Session Frame sono referenziati da questa V1 (M4 vi appoggia l'obbligo di reversibilità; il budget temporale vi risiede) ma non sono stati decisi. La proposta corrente è la partizione per mutabilità — Workflow revisionabile, Execution Record append-only, Session Frame immutabile — ma la decisione resta formalmente aperta. **È il punto che blocca più cose e andrebbe affrontato per primo.**

**2. Request Anchor sotto input multi-turno.** La politica _immutabile_ regge finché l'utente parla una volta sola. Quando risponde a una domanda a metà sessione, la sua formulazione grezza non ha collocazione. I crash test eseguiti non coprono questo scenario, quindi la V1 non lo modifica. Va validato con un caso dedicato.

**3. Request Anchor come macro-sezione.** Usato solo al bootstrap e dalla Human Response. Sopravvive per la sua politica di mutazione, ma è più un campo privilegiato che una macro-sezione.

**4. Struttura interna di Decision Criteria.** Il Test Case 03 produce un ordinamento parziale. Non è ancora chiaro se serva un ordinamento totale, contestuale, o pesato — né come si risolvano criteri in conflitto.

**5. Required Output derivato.** Regge su TC01, TC03, TC04 e TC05, ma la validazione definitiva richiede la progettazione della Framework Response, come già previsto dalla nota sulla sezione Required Output.

**6. Partizione interna della Knowledge Base.** Il Test Case 05 mantiene quattro ipotesi concorrenti trattate uniformemente tramite uno stato. Se fatti stabiliti e ipotesi aperte richiedano separazione è una questione di campo, da affrontare nella revisione dedicata.

## Punto chiuso rispetto alla V0

La V0 lasciava aperto se il Constraint Set fosse una vista tipizzata sulla Knowledge Base. La stratificazione risponde: **ogni** sezione dello strato impegnato è, in senso stretto, un insieme di impegni su credenze. Le sezioni restano comunque distinte, perché il criterio di partizione non è l'origine dell'informazione ma il modo in cui fallisce.