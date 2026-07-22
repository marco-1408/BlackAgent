
# JASP Manifesto

## Versione 0.1

### BlackAgent Framework

  
  

---

  
  

# Cos'è JASP

  
  

JASP (Jens AI Semantic Protocol) è il protocollo di comunicazione tra il Workflow del framework BlackAgent e il modello LLM.

  
  

JASP NON descrive la richiesta dell'utente.

  
  

JASP descrive lo stato operativo del problema nel modo più strutturato possibile affinché il modello possa ragionare con il minimo spreco cognitivo e la minima ambiguità.

  
  

Il Workflow viene progettato per soddisfare i requisiti di JASP.

  
  

Non il contrario.

  
  

---

  
  

# Filosofia del progetto

  
  

L'obiettivo non è costruire un prompt.

  
  

L'obiettivo è costruire una rappresentazione strutturata dello stato operativo che permetta al modello di:

  
  

- comprendere rapidamente il contesto;

- individuare il dominio corretto;

- minimizzare il ragionamento inutile;

- mantenere il focus sull'obiettivo;

- costruire una risposta coerente.

  
  

---

  
  

# Principi Fondamentali

  
  

## 1. Principio dei Requisiti Cognitivi

  
  

Non si progetta prima il Workflow.

  
  

Si progettano prima i requisiti cognitivi del modello.

  
  

Ordine di progettazione:

  
  

LLM

  
  

↓

  
  

JASP

  
  

↓

  
  

Workflow

  
  

↓

  
  

Planner

  
  

↓

  
  

Framework

  
  

---

  
  

## 2. Principio della Minimizzazione dell'Ambiguità

  
  

Ogni informazione inserita nel protocollo deve ridurre:

  
  

- ambiguità;

- ridondanza;

- interpretazioni multiple.

  
  

Ogni informazione deve avere una sola responsabilità.

  
  

---

  
  

## 3. Principio della Convergenza Semantica

  
  

Ogni concetto importante deve essere descritto tramite un insieme minimo di proprietà coerenti e altamente discriminanti.

  
  

L'obiettivo è aumentare la probabilità che il modello individui rapidamente il dominio semantico corretto.

  
  

Non conta la quantità di informazioni.

  
  

Conta la qualità delle informazioni.

  
  

---

  
  

## 4. Principio della Responsabilità Unica

  
  

Ogni sezione del protocollo deve rispondere ad una sola domanda cognitiva.

  
  

Una sezione.

  
  

Una responsabilità.

  
  

---

  
  

## 5. Principio del Workflow come Stato della Conoscenza

  
  

Il Workflow rappresenta esclusivamente la migliore conoscenza disponibile nel momento corrente.

  
  

Può essere incompleto.

  
  

Può contenere informazioni Unknown.

  
  

Il Workflow evolve durante l'interazione.

  
  

---

  
  

## 6. Principio Evolutivo

  
  

Ogni iterazione deve migliorare il Workflow successivo.

  
  

Workflow

  
  

↓

  
  

JASP

  
  

↓

  
  

LLM

  
  

↓

  
  

Nuove informazioni

  
  

↓

  
  

Workflow aggiornato

  
  

---

  
  

## 7. Principio della Risposta Computabile

  
  

Il modello deve produrre una risposta strutturata destinata esclusivamente al framework.

  
  

Questa risposta deve poter essere interpretata automaticamente per aggiornare:

  
  

- Workflow;

- State;

- Session.

  
  

---

  
  

## 8. Principio della Doppia Rappresentazione

  
  

Ogni risposta del modello deve essere separata in due viste.

  
  

Human Response

  
  

Destinata all'utente.

  
  

Framework Response

  
  

Destinata esclusivamente al framework.

  
  

Le due rappresentazioni descrivono lo stesso risultato ma con obiettivi differenti.

  
  

---

  
  

## 9. Principio del Recupero Automatico

  
  

Prima di richiedere informazioni all'utente, il framework deve tentare di recuperarle automaticamente quando possibile.

  
  

Ordine di priorità:

  
  

Workflow

  
  

↓

  
  

Recupero automatico

  
  

↓

  
  

Workflow aggiornato

  
  

↓

  
  

JASP

  
  

↓

  
  

LLM

  
  

↓

  
  

Utente (solo se necessario)

  
  

---

  
  

## 10. Principio della Trasparenza Operativa

  
  

Ogni operazione automatica eseguita dal framework deve essere comunicata all'utente.

  
  

Il framework deve sempre spiegare:

  
  

- cosa ha fatto;

- come lo ha fatto;

- perché lo ha fatto.

  
  

BlackAgent è anche uno strumento didattico.

  
  

---

  
  

## 11. Principio della Gerarchia degli Obiettivi

  
  

Ogni processo deve mantenere due livelli di obiettivo.

  
  

Strategic Goal

  
  

Obiettivo generale della sessione.

  
  

Operational Goal

  
  

Obiettivo del ciclo corrente.

  
  

Il modello non deve mai perdere il collegamento tra i due.

  
  

---

  
  

## 12. Principio della Giustificazione

  
  

Ogni elemento del framework deve poter rispondere alla domanda:

  
  

"Questa informazione aumenta realmente la capacità del modello di prendere una decisione migliore?"

  
  

Se la risposta è NO,

  
  

quell'elemento non dovrebbe esistere.

  
  

---

  
  

# Obiettivo Finale

  
  

L'obiettivo di JASP non è descrivere la richiesta dell'utente.

  
  

L'obiettivo è rappresentare il problema nel modo più strutturato, coerente e semanticamente efficiente possibile affinché il modello possa prendere decisioni corrette con il minimo spreco di ragionamento.

  
  

---

  
  

# Stato del Manifesto

  
  

Versione: 0.1

  
  

Questo documento rappresenta la base teorica del protocollo JASP.

  
  

Ogni modifica futura dovrà rispettare i principi descritti in questo manifesto oppure motivarne esplicitamente la violazione.

---

1) Il workflow rappresent la conoscenza corrente non quella idele
2) Il palnner il goal con la conoscenza disponibile e genera i goal mancanti
3) Il framework pianifica in modo incrementale, non predittivo.