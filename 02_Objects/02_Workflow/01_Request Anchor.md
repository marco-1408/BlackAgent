# Request Anchor

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Ancorato**

---

# Definizione

## Scopo

Custodire la richiesta originale dell'utente nella sua formulazione integrale.

Il Request Anchor **non interpreta** la richiesta.

Il Request Anchor **non struttura** la richiesta.

Rappresenta esclusivamente il testo così come è stato ricevuto, prima di qualsiasi elaborazione del framework.

---

## Domanda Architetturale

> Qual è l'intento originale dell'utente, prima di ogni interpretazione?

---

## Input

Request, ricevuta dall'Agent al bootstrap.

---

## Output

- Provenienza referenziabile dalla [[03_Knowledge Base]]
- Materiale per la Human Response

---

# Responsabilità

Il Request Anchor è responsabile esclusivamente della **custodia fedele** della richiesta.

Non è responsabile di:

- interpretare la richiesta;
- normalizzare, riassumere o tradurre il testo;
- estrarre entità, vincoli o obiettivi;
- rappresentare lo Strategic Goal.

Ogni operazione di estrazione produce credenze nella [[03_Knowledge Base]] e non modifica in alcun modo il Request Anchor.

---

# Motivazione progettuale

Ogni altra sezione del Workflow è un'**interpretazione**.

L'Operational Frame è un'interpretazione del contesto. Il Plan è un'interpretazione dell'obiettivo. I Constraints sono un'interpretazione dei limiti.

Quando l'interpretazione iniziale è sbagliata, il framework deve poter re-inferire a partire dall'originale e non da una lettura già distorta.

Il **Test Case 05 — Chaos Test** rende questo scenario concreto: il dominio reale del problema viene riconosciuto solo alla terza iterazione, dopo che la Mission iniziale si è rivelata errata. Senza un ancoraggio immutabile, la re-inferenza opererebbe su una rappresentazione già contaminata dall'errore che sta cercando di correggere.

Il Request Anchor è inoltre l'unico elemento del Workflow la cui verità non dipende dallo stato del mondo. Non può essere falsificato da nuove evidenze: l'utente ha scritto quel testo, e continuerà ad averlo scritto.

---

# Politica di mutazione

**Immutabile** — write-once al bootstrap.

## Operazioni ammesse

- scrittura singola, al momento della creazione del Workflow.

## Operazioni vietate

- modifica;
- normalizzazione;
- cancellazione;
- riscrittura a seguito di reinterpretazione.

---

# Relazioni

## Con la Knowledge Base

Il Request Anchor è **referenziato** dalla [[03_Knowledge Base]] come valore di provenienza.

Le informazioni contenute nella richiesta raggiungono lo strato impegnato esclusivamente per questa via, in ottemperanza all'**Invariante di Stratificazione** definito in [[00_Workflow Overview]].

Un vincolo dichiarato dall'utente non diventa direttamente un [[06_Action Constraints|Action Constraint]]: diventa prima una credenza con provenienza `request`, e solo dopo un impegno che la referenzia.

## Con lo strato impegnato

**Nessuna relazione diretta.**

Nessuna sezione dello strato impegnato può referenziare il Request Anchor.

## Con la Human Response

Il Request Anchor fornisce il riferimento all'intento originale utilizzato per verificare che la risposta finale risponda effettivamente a ciò che è stato chiesto.

---

# Principi architetturali applicabili

---

## Principio dell'Ancoraggio

Deve sempre esistere almeno un elemento del Workflow non soggetto a revisione, rispetto al quale ogni interpretazione possa essere ricostruita.

Un sistema in cui ogni rappresentazione è revisionabile non possiede un punto fermo dal quale ripartire dopo un errore di interpretazione.

---

## Principio della Stratificazione

Il Request Anchor appartiene allo **Strato Ancorato**.

Non contiene interpretazioni e non può essere referenziato dallo strato impegnato.

---

## Principio della Single Source of Truth

La formulazione originale della richiesta esiste in un solo luogo.

Nessuna sezione può conservarne una copia, nemmeno parziale o normalizzata.

---

# Questioni aperte

---

## 1. Input multi-turno

La politica di immutabilità regge finché l'utente interviene una sola volta.

Quando il framework pone una domanda e l'utente risponde in linguaggio naturale a metà sessione, quella formulazione grezza non ha attualmente collocazione.

Le opzioni identificate:

- il Request Anchor diventa **append-only**, custodendo la sequenza degli interventi dell'utente;
- gli interventi successivi vengono trattati come artefatti e registrati nell'[[02_Artifact Index]];
- esiste una casa distinta non ancora identificata.

I crash test eseguiti non coprono questo scenario. La decisione richiede un caso d'uso dedicato e non viene anticipata.

---

## 2. Statuto di macro-sezione

Il Request Anchor è utilizzato esclusivamente al bootstrap e dalla Human Response.

Sopravvive come sezione autonoma unicamente per la sua politica di mutazione, che è diversa da quella di ogni altra sezione.

Resta da valutare se sia una macro-sezione o un campo privilegiato di un contenitore più ampio. La risposta dipende in parte dall'esito della questione 1: se diventasse append-only e multi-elemento, lo statuto di sezione sarebbe pienamente giustificato.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo e politica di mutazione sono considerati stabili.

Lo statuto di macro-sezione è provvisorio.
