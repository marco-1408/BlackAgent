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
