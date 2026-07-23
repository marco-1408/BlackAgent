# Artifact Index

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Ancorato**

---

# Definizione

## Scopo

Mantenere riferimenti stabili agli artefatti grezzi disponibili al framework.

L'Artifact Index **non contiene i payload**.

L'Artifact Index **non interpreta** gli artefatti.

Rappresenta esclusivamente l'insieme delle evidenze materiali esistenti e il modo per accedervi.

---

## Domanda Architetturale

> Quali evidenze grezze esistono e come vi si accede in modo stabile?

---

## Input

- Artefatti forniti dall'utente al bootstrap
- Artefatti prodotti dall'Executor durante l'esecuzione
- Artefatti prodotti dal modello, quando materializzati

---

## Output

Identificatori stabili, referenziabili come provenienza dalla [[03_Knowledge Base]].

---

# Responsabilità

L'Artifact Index è responsabile esclusivamente di **indicizzare** gli artefatti.

Non è responsabile di:

- conservare i contenuti degli artefatti;
- interpretare gli artefatti;
- valutarne l'affidabilità;
- estrarne informazioni.

Ogni giudizio su un artefatto — inclusa la sua affidabilità — è una credenza e appartiene alla [[03_Knowledge Base]].

---

# Motivazione progettuale

## Perché i payload restano fuori

L'Executor produce artefatti che non sono conoscenza: un'immagine disco, un dump di memoria, una cattura di rete, l'output XML di uno scanner.

Se questi contenuti entrassero nel Workflow, il Workflow cesserebbe di essere un modello di stato e diventerebbe un data lake, con conseguenze immediate su serializzazione, validazione e proiezione.

Se non entrasse nulla, la provenienza della [[03_Knowledge Base]] non sarebbe verificabile.

L'Artifact Index è la soluzione minima: il Workflow conserva **riferimenti e nient'altro**.

## Perché serve un indice separato dall'evidenza

Il **Test Case 01 — Digital Forensics** impone il vincolo *"ogni conclusione deve essere supportata da evidenza"*.

Perché il framework possa verificare quel vincolo — e non limitarsi a sperare che il modello lo rispetti — ogni credenza deve poter puntare a un riferimento risolvibile. Senza identificatori stabili il vincolo è dichiarativo, non controllabile.

## Correzione rispetto alla V0

La V0 definiva questa sezione come indice degli *"artefatti prodotti dall'Executor"*.

Il crash test su TC01 ha dimostrato che la definizione è sbagliata: tutti e sei gli artefatti del caso sono **forniti dall'utente al bootstrap**, prima che l'Executor esegua alcunché. La definizione originale avrebbe prodotto un indice sistematicamente vuoto nell'intero dominio forense.

L'origine dell'artefatto è quindi una proprietà da rappresentare, non un vincolo da assumere.

---

# Politica di mutazione

**Append-only.**

## Operazioni ammesse

- registrazione di un nuovo artefatto.

## Operazioni vietate

- rimozione di un artefatto registrato;
- riscrittura di un riferimento esistente;
- annotazione interpretativa.

Un artefatto registrato resta registrato per l'intera sessione, anche quando l'evidenza si rivela irrilevante, inaffidabile o fuorviante.

La ragione è che le credenze già derivate da quell'artefatto continuano a referenziarlo, e la loro tracciabilità non può dipendere dalla valutazione successiva della fonte.

---

# Relazioni

## Con la Knowledge Base

L'Artifact Index è **referenziato** dalla [[03_Knowledge Base]] come valore di provenienza.

La relazione è unidirezionale: l'Artifact Index non conosce le credenze che lo referenziano.

## Il caso dell'artefatto inaffidabile

Nel **Test Case 01** emerge uno scostamento di quaranta minuti tra l'orologio dell'host e quello del firewall.

Questa informazione **non annota l'Artifact Index**.

È una credenza sull'affidabilità di un artefatto, vive nella [[03_Knowledge Base]] e referenzia l'artefatto come oggetto.

La distinzione è ciò che mantiene l'Artifact Index puramente append-only e privo di interpretazione: se le valutazioni di affidabilità fossero annotazioni sull'indice, l'indice diventerebbe revisionabile e perderebbe il proprio statuto di strato ancorato.

## Con lo strato impegnato

**Nessuna relazione diretta**, in ottemperanza all'Invariante di Stratificazione.

## Con l'Executor

L'Executor registra gli artefatti che produce. Non scrive in nessun'altra sezione del Workflow.

---

# Principi architetturali applicabili

---

## Principio del Riferimento

Il Workflow conserva riferimenti agli artefatti, mai i loro contenuti.

---

## Principio della Separazione tra Evidenza e Interpretazione

L'artefatto è materiale.

Ciò che l'artefatto significa è una credenza.

I due livelli non condividono contenitore, politica di mutazione né strato.

---

## Principio della Stratificazione

L'Artifact Index appartiene allo **Strato Ancorato**.

Non contiene interpretazioni e non può essere referenziato dallo strato impegnato.

---

## Principio della Tracciabilità

Ogni conclusione prodotta dal framework deve poter essere ricondotta all'evidenza che la supporta.

L'Artifact Index è il terminale di quella catena.

---

# Questioni aperte

---

## 1. Ciclo di vita dei payload

L'indice è append-only, ma i contenuti referenziati vivono all'esterno del Workflow.

Non è ancora definito chi ne governi persistenza, posizione e retention, né cosa accada quando un riferimento non è più risolvibile.

La domanda si intreccia con la questione del **Persistent Context** aperta in [[00_Workflow Overview]].

---

## 2. Artefatti volatili

Alcune evidenze sono intrinsecamente transitorie: lo stato della memoria di un processo attivo, una connessione di rete in corso, l'output di un comando non riproducibile.

Un riferimento a un'evidenza non più riproducibile ha uno statuto diverso da un riferimento a un file su disco, e questa differenza è epistemicamente rilevante.

Se debba essere rappresentata qui o nella credenza che referenzia l'artefatto è ancora da decidere.

---

## 3. Granularità del riferimento

Il **Test Case 01** produce riferimenti a livello di intervallo di righe di un file di log.

Non è ancora stabilito se la granularità sotto il livello di artefatto appartenga a questa sezione oppure alla provenienza della credenza.

È una questione di campo e verrà affrontata nella revisione dedicata.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo, politica di mutazione e separazione tra evidenza e interpretazione sono considerati stabili.

Il ciclo di vita dei payload dipende dalla decisione sul Persistent Context.
