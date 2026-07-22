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