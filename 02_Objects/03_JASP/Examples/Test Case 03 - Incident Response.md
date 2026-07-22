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