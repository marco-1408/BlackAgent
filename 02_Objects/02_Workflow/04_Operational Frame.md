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
