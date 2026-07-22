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