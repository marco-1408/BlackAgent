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
