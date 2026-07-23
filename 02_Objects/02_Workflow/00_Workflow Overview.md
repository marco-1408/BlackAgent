# Workflow Overview

---

## Stato

🔄 **Draft**

Versione: **1.0**

Sostituisce: `01_Workflow Overview.md` (segnaposto)

---

# Definizione

## Scopo

Il Workflow rappresenta lo stato interno completo del framework BlackAgent durante una sessione.

È la **single source of truth** del framework: ogni informazione utilizzata per ragionare, pianificare, decidere o rispondere ha esattamente una casa autorevole al suo interno.

Il Workflow **non è un artefatto di comunicazione**.

Non viene mai inviato all'LLM di ragionamento. Il modello riceve esclusivamente il protocollo JaSP, che è una proiezione del Workflow.

---

## Domanda Architetturale

> Qual è lo stato completo del framework nel momento corrente?

---

## Input

- Request (bootstrap)
- Session Frame (bootstrap)
- Framework Response (ogni iterazione)
- Output dell'Executor (ogni iterazione)

---

## Output

- JaSP, tramite il JaSP Formatter
- Human Response, tramite lo Human Response Builder

---

# Relazione con JaSP

`JASP = f(Workflow)`

Il Workflow deve contenere tutta la conoscenza necessaria affinché il JaSP Formatter possa costruire integralmente **Operational Environment**, **Goal**, **Constraints** e **Required Output**.

Questo vincolo determina la **copertura** del Workflow, non la sua **forma**.

Il Workflow non replica la partizione di JaSP.

JaSP è partizionato per domande cognitive del modello.

Il Workflow è partizionato per natura epistemica e politica di mutazione.

Fondere i due criteri accoppierebbe il modello dati al protocollo: ogni evoluzione della proiezione — ad esempio l'introduzione della futura sezione Decision Context — diventerebbe una migrazione di dati anziché una modifica di formattazione.

---

# Architettura a tre strati

Le macro-sezioni del Workflow non sono pari. Sono organizzate in tre strati con **dipendenza unidirezionale**.

```
STRATO ANCORATO          Request Anchor · Artifact Index
   ↑ referenziato da
STRATO EPISTEMICO        Knowledge Base
   ↑ referenziato da
STRATO IMPEGNATO         Operational Frame · Decision Criteria
                         Action Constraints · Output Constraints · Plan
```

---

## Strato Ancorato

Immutabile o append-only.

Non contiene interpretazioni.

Costituisce il fondamento verificabile della provenienza.

---

## Strato Epistemico

Graduato e non-monotono.

Contiene ciò che il framework **crede**, con quanta forza e sulla base di cosa.

---

## Strato Impegnato

Piatto, categorico, azionabile.

Contiene ciò su cui il framework **ha deciso di agire**.

---

## Invariante di Stratificazione

> Lo strato impegnato non referenzia mai direttamente lo strato ancorato.
> Ogni giustificazione passa dalla Knowledge Base.

L'invariante vale **senza eccezioni**, incluse le informazioni dichiarate esplicitamente dall'utente.

Un vincolo dichiarato nella Request non diventa direttamente un Action Constraint.

Diventa prima una credenza — *"l'utente ha dichiarato X"*, con provenienza `request` e confidenza alta ma non certa, poiché il parsing può sbagliare e l'utente può ricordare male — e solo successivamente un impegno che la referenzia.

### Conseguenza sul ciclo di vita

Ogni ciclo assume la stessa forma:

```
popolare la Knowledge Base
        ↓
impegnare
```

Il bootstrap non è un percorso speciale. È il primo giro di un percorso unico.

---

# Indice delle macro-sezioni

| # | Sezione | Strato | Mutazione | JaSP |
|---|---|---|---|---|
| 01 | [[01_Request Anchor]] | Ancorato | Immutabile | — |
| 02 | [[02_Artifact Index]] | Ancorato | Append-only | — |
| 03 | [[03_Knowledge Base]] | Epistemico | Non-monotona | — |
| 04 | [[04_Operational Frame]] | Impegnato | Sostituzione | Operational Environment |
| 05 | [[05_Decision Criteria]] | Impegnato | Additiva | *(futura Decision Context)* |
| 06 | [[06_Action Constraints]] | Impegnato | Additiva | Constraints |
| 07 | [[07_Output Constraints]] | Impegnato | Additiva | Required Output |
| 08 | [[08_Plan]] | Impegnato | Volatile | Goal |

---

# Copertura JaSP

| Sezione JaSP | Alimentata da | Tipo |
|---|---|---|
| Operational Environment | Operational Frame | diretta |
| Goal | Plan | diretta |
| Constraints | Action Constraints | diretta |
| Required Output | Plan + Knowledge Base + Output Constraints | **derivata** |
| *(futura)* Decision Context | Decision Criteria | diretta |

Provenienza epistemica e stato di validazione sono proiettati come annotazioni sugli elementi delle sezioni sopra, non come sezione JaSP autonoma.

---

# Principi architetturali

---

## Principio della Single Source of Truth

Ogni informazione ha esattamente una casa autorevole.

SSOT vieta la duplicazione, non la partizione.

Due sezioni con contenuti disgiunti soddisfano SSOT perfettamente.

---

## Principio del Modello Interno

Il Workflow è progettato per essere aggiornato, validato e manipolato dai componenti del framework.

Non è progettato per la leggibilità del modello.

---

## Principio dello Scheletro Fisso

Il Workflow possiede sempre lo stesso insieme chiuso di macro-sezioni, indipendentemente dalla richiesta dell'utente.

Ogni sezione esiste perché un fabbisogno informativo di JaSP la richiede, mai perché un dominio applicativo la suggerisce.

Le collezioni interne alle sezioni restano a cardinalità aperta.

---

## Principio dell'Ignoranza Tipizzata

L'assenza di conoscenza è rappresentata esplicitamente.

Un campo mancante è ambiguo: non noto, non applicabile, non ancora richiesto.

Un campo `Unknown` è un buco dichiarato, con un nome, sul quale il framework può pianificare.

---

## Principio Primitivo/Derivato

Nulla di ricalcolabile a partire da altro stato del Workflow viene persistito.

Persistere dati derivati introdurrebbe un problema di invalidazione **dentro** la source of truth, invisibile a qualunque validatore di schema.

Applicazioni note: la **Priority** dei Goal e il **Required Output** restano derivati.

---

## Principio del Ciclo di Vita Unico

Il Workflow è un solo oggetto con un solo ciclo di vita.

Non esistono stati distinti "appena creato" e "operativo".

La maturità del Workflow è un predicato derivato — *"è sufficiente a generare un JaSP valido?"* — non un flag persistito.

Uno stato che può regredire non è uno stato: il Test Case 05 mostra che una sezione già popolata può tornare a `Unknown`.

---

## Principio della Divergenza dei Fallimenti

Due informazioni appartengono a sezioni diverse quando **falliscono in modo diverso**, non quando parlano di cose diverse.

Una credenza sbagliata si corregge.

Un vincolo violato è un danno.

Un criterio decisionale mal pesato produce un piano subottimo ma valido.

Questo è il criterio di partizione del Workflow.

---

## Principio della Commitment Esplicita

Ogni elemento dello strato impegnato deve referenziare la credenza che lo giustifica.

L'impegno è un atto tracciabile, non una copia.

Il crollo della confidenza di una credenza marca automaticamente come da rivedere ogni impegno che la referenzia.

---

# Oggetti adiacenti

Il Workflow non è l'unico oggetto persistente del framework.

Sono referenziati ma **non ancora decisi formalmente**:

- **Execution Record** — registro append-only degli eventi di esecuzione. Ospita l'atto (*"all'iterazione 2 è stata isolata eth0"*) mentre il Workflow ospita lo stato risultante.
- **Session Frame** — configurazione immutabile della sessione: capabilities dell'Executor, autorizzazioni, budget temporale.

La proposta corrente è la **partizione per mutabilità**: il Workflow è revisionabile, l'Execution Record è append-only, il Session Frame è immutabile. Tre politiche di scrittura incompatibili non possono convivere in un unico oggetto.

Vedi *Questioni aperte*, punto 1.

---

# Questioni aperte

---

## 1. Confine con il Persistent Context

Execution Record e Session Frame sono referenziati da più sezioni del Workflow — l'obbligo di reversibilità delle azioni `caused`, il budget temporale — ma il loro statuto non è deciso.

**È il punto che blocca il maggior numero di decisioni successive e va affrontato per primo.**

---

## 2. Request Anchor sotto input multi-turno

La politica di immutabilità regge finché l'utente parla una volta sola.

Vedi [[01_Request Anchor]].

---

## 3. Required Output derivato

Regge su tutti i test case eseguiti, ma la validazione definitiva richiede la progettazione della **Framework Response**.

Esiste una dipendenza circolare: Workflow ← Required Output ← Framework Response ← Workflow.

Non è risolvibile linearmente. Si può solo scegliere dove tagliarla e dichiarare quali parti restano provvisorie.

---

## Stato della sezione

Versione: 1.0 (Draft)

La struttura a tre strati e l'insieme delle macro-sezioni sono considerati stabili a livello concettuale.

Le revisioni successive riguarderanno i campi interni di ciascuna sezione, affrontati una sezione alla volta.
