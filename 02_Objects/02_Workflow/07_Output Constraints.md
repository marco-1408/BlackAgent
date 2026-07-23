# Output Constraints

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Origine: scissione del Constraint Set della V0 (modifica M2)

---

# Definizione

## Scopo

Rappresentare i vincoli che la **risposta prodotta** deve soddisfare.

Un Output Constraint non limita l'azione.

Un Output Constraint non definisce il contenuto della risposta.

Definisce esclusivamente le **proprietà** che la risposta deve possedere.

---

## Domanda Architetturale

> Quali proprietà deve possedere la risposta prodotta?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]], quasi interamente al bootstrap.

---

## Output

Contributo alla sezione **Required Output** del protocollo JaSP, che resta derivata.

---

# Responsabilità

Gli Output Constraints sono responsabili esclusivamente dei requisiti di forma della risposta.

Non sono responsabili di:

- definire **cosa** la risposta debba contenere, che deriva dal Current Goal e dagli Unknown aperti;
- limitare l'azione, che appartiene a [[06_Action Constraints]];
- verificare la conformità della risposta prodotta.

La distinzione tra **cosa** e **come** è la ragione d'essere di questa sezione.

---

# Motivazione progettuale

## L'evidenza

Il crash test sul **Test Case 01 — Digital Forensics** ha mostrato che quattro dei sei vincoli del caso non limitano l'azione:

```
Every conclusion must be supported by evidence
Every hypothesis must specify its confidence level
```

Questi vincoli non impediscono nulla al framework. Impongono proprietà alla conclusione.

Il **Test Case 04 — Pentesting** porta il fenomeno all'estremo: la ricostruzione dell'intero percorso professionale, ipotesi scartate incluse, è un requisito sulla **forma della risposta**, non sull'azione. In quel caso l'obiettivo dichiarato dall'utente non è eseguire un exploit, ma produrre una rappresentazione difendibile del processo seguito.

## Il motivo architetturale decisivo

Questa sezione è ciò che rende il **Required Output derivabile anziché persistito**.

```
Required Output  =  Current Goal          (cosa serve ora)
                 +  Unknown aperti        (cosa manca)
                 +  Output Constraints    (che forma deve avere)
```

Senza la scissione del Constraint Set, il Required Output avrebbe dovuto esistere come sezione autonoma del Workflow — con tutti i problemi di sincronizzazione che la V0 aveva già evitato altrove.

## Simmetria con i Decision Criteria

Le due modifiche strutturali della V1 non sono aggiunte indipendenti.

Entrambe esistono per **riparare la derivabilità**:

| Sezione | Rende derivabile |
|---|---|
| [[05_Decision Criteria]] | Priority |
| Output Constraints | Required Output |

La V0 applicava il Principio Primitivo/Derivato agli output senza garantire una casa agli input. La V1 chiude entrambe le lacune con lo stesso movimento.

---

# Politica di mutazione

**Revisionabile additiva**, molto stabile.

## Operazioni ammesse

- aggiunta di un nuovo requisito;
- inasprimento di un requisito esistente;
- rilassamento esplicito, con motivazione.

## Operazioni vietate

- rimozione silenziosa;
- impegno privo di commitment link.

## Sulla stabilità

È la sezione più stabile dello strato impegnato.

Nasce quasi interamente al bootstrap, poiché i requisiti di forma della risposta derivano dalle aspettative dell'utente, che raramente cambiano durante la sessione.

Un requisito può però emergere in corso d'opera: la scoperta di un contesto legale o di conformità può introdurre obblighi di documentazione inizialmente assenti.

---

# Relazioni

## Con la Knowledge Base

Ogni requisito referenzia la credenza che lo giustifica.

## Con il Plan

Il [[08_Plan]] fornisce il Current Goal, che determina **cosa** la risposta debba contenere.

Gli Output Constraints determinano **come**.

Le due sezioni concorrono al medesimo output derivato senza sovrapporsi.

## Con JaSP

Contribuisce parzialmente alla sezione **Required Output**, insieme al [[08_Plan]] e alla [[03_Knowledge Base]].

È l'unica sezione del Workflow che alimenta una sezione JaSP **derivata** anziché diretta.

## Con Framework Response e Human Response

Alcuni requisiti riguardano la risposta destinata all'utente, altri quella destinata al framework.

Questa sezione **non distingue ancora** i due destinatari: vedi questione aperta 1.

---

# Principi architetturali applicabili

---

## Principio della Divergenza dei Fallimenti

Un Output Constraint violato produce una risposta malformata — recuperabile.

Un [[06_Action Constraints|Action Constraint]] violato produce un danno — spesso no.

I due gruppi non condividono contenitore.

---

## Principio Primitivo/Derivato

Questa sezione esiste affinché il Required Output possa restare derivato.

---

## Principio della Utilità

Ogni requisito rappresentato deve essere effettivamente utilizzato.

Un requisito che non modifica né la risposta né una decisione del framework non appartiene a questa sezione.

---

## Principio della Commitment Esplicita

Ogni requisito referenzia la credenza che lo giustifica.

---

# Questioni aperte

---

## 1. Destinatario del requisito

**Cinque test case consecutivi** hanno rilevato lo stesso schema nella sezione Required Output di JaSP:

- alcune informazioni sono destinate al Planner;
- altre alla Framework Response;
- altre esclusivamente alla Human Response.

Elementi come `Goal Graph updates` o `Recommended next objective` non servono all'utente: servono al framework.

Se gli Output Constraints debbano dichiarare il proprio destinatario è la questione più rilevante di questa sezione, e **non è decidibile prima della progettazione della Framework Response**.

È la manifestazione locale della dipendenza circolare dichiarata in [[00_Workflow Overview]]:

```
Workflow ← Required Output ← Framework Response ← Workflow
```

---

## 2. Ambito temporale

Alcuni requisiti valgono per ogni iterazione — *ogni conclusione supportata da evidenza*.

Altri valgono solo per la risposta finale — la ricostruzione completa del percorso richiesta dal **Test Case 04**.

Applicare i secondi ad ogni iterazione produrrebbe un costo cognitivo inutile e violerebbe il Principio della Minimalità di JaSP.

Se l'ambito debba essere rappresentato o derivato dallo stato del [[08_Plan]] non è deciso.

---

## 3. Verifica della conformità

Non è deciso chi verifichi che la risposta prodotta soddisfi effettivamente i requisiti, né cosa accada in caso di violazione: rigetto della risposta, richiesta di correzione al modello, o annotazione.

La decisione è fuori dal perimetro del Workflow ma condiziona la struttura interna del requisito, che deve essere formulato in modo verificabile.

---

## 4. Validazione definitiva bloccata

La scelta di mantenere il Required Output derivato regge su tutti i test case eseguiti.

La validazione definitiva richiede la progettazione della **Framework Response**, come già previsto dalla nota sulla sezione Required Output di JaSP.

Fino ad allora questa sezione va considerata **provvisoria per costruzione**, non per incompletezza.

---

## Stato della sezione

Versione: 0.1 (Draft)

Esistenza, separazione dagli Action Constraints e ruolo nella derivabilità del Required Output sono considerati stabili.

La struttura interna dipende dalla progettazione della Framework Response.
