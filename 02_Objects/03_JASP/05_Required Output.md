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