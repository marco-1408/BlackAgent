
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