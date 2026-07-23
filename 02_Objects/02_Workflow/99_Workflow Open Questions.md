# Workflow — Open Questions

---

## Stato

🔄 **Backlog attivo**

Versione: **1.0**

Riferimento: **Workflow V1**

---

# Definizione

## Scopo

Raccogliere in modo ordinato tutte le questioni architetturali rimaste aperte al termine della progettazione della Workflow V1.

Questo documento **non propone soluzioni**.

Rappresenta il backlog architetturale del Workflow e viene aggiornato durante la progettazione degli oggetti e dei componenti successivi, verificando progressivamente quali questioni si chiudono.

---

## Convenzioni

Ogni questione possiede un identificatore stabile nella forma `WQ-nn`, utilizzabile come riferimento dagli altri documenti del progetto.

Gli identificatori non vengono riassegnati. Una questione risolta mantiene il proprio identificatore e cambia esclusivamente stato.

**Stato** — `Aperta` · `In analisi` · `Risolta` · `Superata`

**Priorità**

- **Alta** — blocca il passo successivo della progettazione, oppure mette in discussione una decisione già consolidata;
- **Media** — richiede un componente non ancora progettato, ma non blocca il passo immediatamente successivo;
- **Bassa** — raffinamento rinviabile senza costo architetturale.

---

# Indice

| ID | Titolo | Sezione | Priorità | Stato |
|---|---|---|---|---|
| WQ-01 | Confine con il Persistent Context | Overview | Alta | Aperta |
| WQ-02 | Propagazione della revisione sugli impegni | Knowledge Base · Operational Frame | Alta | Aperta |
| WQ-03 | Asimmetria tra confidenza e forza del vincolo | Action Constraints | Alta | Aperta |
| WQ-04 | Immutabilità dello Strategic Goal | Plan | Alta | Aperta |
| WQ-05 | Molteplicità degli asset | Operational Frame | Alta | Aperta |
| WQ-06 | Destinatario dei requisiti di output | Output Constraints | Alta | Aperta |
| WQ-07 | Eliminazione dei Goal e asimmetria dell'abbandono | Plan · Knowledge Base | Media | Aperta |
| WQ-08 | Ciclo di vita dei payload | Artifact Index | Media | Aperta |
| WQ-09 | Struttura dell'ordinamento delle preferenze | Decision Criteria | Media | Aperta |
| WQ-10 | Criteri decisionali in conflitto | Decision Criteria | Media | Aperta |
| WQ-11 | Confine tra preferenza e vincolo | Decision Criteria · Action Constraints | Media | Aperta |
| WQ-12 | Ambito di validità degli impegni | Decision Criteria · Action Constraints | Media | Aperta |
| WQ-13 | Momento del calcolo della Priority | Plan | Media | Aperta |
| WQ-14 | Rappresentazione della confidenza | Knowledge Base | Media | Aperta |
| WQ-15 | Input multi-turno dell'utente | Request Anchor | Media | Aperta |
| WQ-16 | Verifica del rispetto degli Action Constraints | Action Constraints | Media | Aperta |
| WQ-17 | Verifica della conformità della risposta | Output Constraints | Media | Aperta |
| WQ-18 | Ambito temporale dei requisiti di output | Output Constraints | Media | Aperta |
| WQ-19 | Statuto di macro-sezione del Request Anchor | Request Anchor | Bassa | Aperta |
| WQ-20 | Origine dell'insieme degli slot | Operational Frame | Bassa | Aperta |
| WQ-21 | Partizione interna delle credenze | Knowledge Base | Bassa | Aperta |
| WQ-22 | Ipotesi mutuamente esclusive | Knowledge Base | Bassa | Aperta |
| WQ-23 | Granularità del riferimento all'artefatto | Artifact Index | Bassa | Aperta |
| WQ-24 | Artefatti volatili | Artifact Index | Bassa | Aperta |
| WQ-25 | Terminazione della decomposizione | Plan | Bassa | Aperta |
| WQ-26 | Vincoli impliciti nel dominio | Action Constraints | Bassa | Aperta |

---

# Priorità Alta

---

## WQ-01 — Confine con il Persistent Context

**Problema**

Non è deciso se Execution Record e Session Frame siano oggetti autonomi oppure debbano essere assorbiti dal Workflow.

Entrambi sono già referenziati da più sezioni della V1 senza possedere uno statuto formale.

**Sezione** — [[00_Workflow Overview]]

**Perché non è risolvibile ora**

La decisione riguarda il perimetro del Workflow, non il suo contenuto. Definirla richiede di progettare i due oggetti candidati, cosa non ancora avvenuta.

**Cosa serve** — progettazione di **Execution Record** e **Session Frame**

**Priorità** — **Alta**

**Note** — blocca WQ-07 e WQ-08. È la questione con il maggior numero di dipendenze del backlog.

---

## WQ-02 — Propagazione della revisione sugli impegni

**Problema**

Il Principio della Commitment Esplicita stabilisce che il crollo di confidenza di una credenza marchi come da rivedere gli impegni che la referenziano.

Non è stabilito **quando** la propagazione venga calcolata, né se un impegno il cui supporto è interamente ritrattato debba decadere automaticamente o richiedere un atto esplicito.

**Sezione** — [[03_Knowledge Base]] · [[04_Operational Frame]]

**Perché non è risolvibile ora**

È una questione di responsabilità, non di modello dati: definisce cosa il Planner debba fare ad ogni iterazione e cosa il Workflow Validator debba controllare.

**Cosa serve** — progettazione del **Planner** e del **Workflow Validator**

**Priorità** — **Alta**

**Note** — collegata a WQ-13. Va decisa prima della progettazione del Planner, non durante.

---

## WQ-03 — Asimmetria tra confidenza e forza del vincolo

**Problema**

Un vincolo scoperto poggia su una credenza con confidenza inferiore a 1.

Applicando il Principio della Commitment Esplicita, il calo di quella confidenza indebolirebbe il vincolo. Per un vincolo di sicurezza il comportamento corretto è l'opposto: l'incertezza dovrebbe rendere il framework più prudente.

Il principio, così come formulato in [[00_Workflow Overview]], non cattura questa asimmetria.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

Mette in discussione un principio già consolidato. Una qualificazione affrettata rischierebbe di indebolire il principio anche dove funziona correttamente.

**Cosa serve** — revisione del **Principio della Commitment Esplicita**, con evidenze da nuovi crash test orientati alla sicurezza

**Priorità** — **Alta**

---

## WQ-04 — Immutabilità dello Strategic Goal

**Problema**

La specifica JaSP dichiara lo Strategic Goal invariante per l'intera durata della sessione.

Lo Strategic Goal è però un impegno su una credenza prodotta interpretando il [[01_Request Anchor]] al bootstrap. Se l'interpretazione è errata, l'immutabilità rende l'errore incorreggibile.

È l'unico elemento dello strato impegnato per cui il commitment link risulterebbe inerte.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Il conflitto è tra una specifica JaSP già stabile e un principio del Workflow già consolidato. Risolverlo richiede di stabilire quale dei due prevalga, decisione che eccede il perimetro del Workflow.

**Cosa serve** — revisione congiunta di `02_Objects/03_JASP/03_Goal.md` e del **Principio della Commitment Esplicita**

**Priorità** — **Alta**

---

## WQ-05 — Molteplicità degli asset

**Problema**

L'Operational Frame prevede un singolo `Current Asset`.

Il Test Case 01 coinvolge simultaneamente cinque sorgenti di evidenza; il Test Case 05 coinvolge più host. Non è deciso se la molteplicità appartenga all'Operational Frame, all'[[02_Artifact Index]] o alla [[03_Knowledge Base]].

**Sezione** — [[04_Operational Frame]]

**Perché non è risolvibile ora**

La collocazione dipende da come venga rappresentata la relazione tra asset ed evidenza, che è una decisione di campo su tre sezioni contemporaneamente.

**Cosa serve** — progettazione dei campi di **Operational Frame**, **Artifact Index** e **Knowledge Base**

**Priorità** — **Alta**

**Note** — rilevata già nella valutazione originale del Test Case 01, prima della progettazione del Workflow.

---

## WQ-06 — Destinatario dei requisiti di output

**Problema**

Cinque test case consecutivi hanno rilevato che il Required Output mescola informazioni destinate al Planner, alla Framework Response e alla Human Response.

Non è deciso se un Output Constraint debba dichiarare il proprio destinatario.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

È la manifestazione locale della dipendenza circolare `Workflow ← Required Output ← Framework Response ← Workflow`. La decisione richiede che almeno uno dei consumatori esista.

**Cosa serve** — progettazione di **Framework Response** e **Human Response**

**Priorità** — **Alta**

**Note** — da questa questione dipende la validazione definitiva della scelta di mantenere il Required Output derivato, che è una delle decisioni centrali della V1.

---

# Priorità Media

---

## WQ-07 — Eliminazione dei Goal e asimmetria dell'abbandono

**Problema**

Il Plan ammette l'eliminazione di Goal; la Knowledge Base vieta la cancellazione in qualunque circostanza.

Il Test Case 04 richiede la ricostruzione dell'intero percorso decisionale, che difficilmente può escludere gli obiettivi abbandonati. L'insieme di stati previsto per un Goal non contempla l'abbandono.

**Sezione** — [[08_Plan]] · [[03_Knowledge Base]]

**Perché non è risolvibile ora**

La memoria degli obiettivi abbandonati potrebbe appartenere al Plan oppure all'Execution Record, il cui statuto non è deciso.

**Cosa serve** — progettazione dell'**Execution Record** (WQ-01)

**Priorità** — **Media**

---

## WQ-08 — Ciclo di vita dei payload

**Problema**

L'Artifact Index è append-only, ma i contenuti referenziati vivono all'esterno del Workflow.

Non è definito chi ne governi persistenza, posizione e retention, né cosa accada quando un riferimento non è più risolvibile.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

La responsabilità della persistenza appartiene a un oggetto non ancora definito.

**Cosa serve** — progettazione di **Execution Record** e **Session Frame** (WQ-01)

**Priorità** — **Media**

---

## WQ-09 — Struttura dell'ordinamento delle preferenze

**Problema**

Il Test Case 03 produce un ordinamento parziale delle preferenze. Non è deciso se serva un ordinamento totale, parziale o pesato, né quale politica applicare alle coppie non confrontabili.

**Sezione** — [[05_Decision Criteria]]

**Perché non è risolvibile ora**

La struttura dell'ordinamento è determinata dalla funzione che lo consuma, non ancora progettata.

**Cosa serve** — progettazione della **funzione di Priority** nel **Planner**

**Priorità** — **Media**

---

## WQ-10 — Criteri decisionali in conflitto

**Problema**

Due criteri possono entrare in conflitto diretto: nel Test Case 03 l'azione più rapida è anche la più invasiva.

Non è deciso se il conflitto vada risolto nel Workflow tramite un meta-ordinamento, delegato alla funzione di Priority, o esposto al modello.

**Sezione** — [[05_Decision Criteria]]

**Perché non è risolvibile ora**

La scelta determina se la risoluzione sia deterministica o richieda inferenza, distinzione che appartiene alla progettazione del Planner.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

---

## WQ-11 — Confine tra preferenza e vincolo

**Problema**

La stessa dichiarazione dell'utente può produrre un Action Constraint o un Decision Criterion.

La regola provvisoria — se il superamento produce un fallimento è un vincolo, se produce un risultato peggiore è un criterio — non è ancora operativa.

**Sezione** — [[05_Decision Criteria]] · [[06_Action Constraints]]

**Perché non è risolvibile ora**

Lo smistamento avviene durante l'interpretazione della richiesta, che è responsabilità della componente inferenziale del Planner.

**Cosa serve** — progettazione del **Planner** (bootstrap semantico)

**Priorità** — **Media**

---

## WQ-12 — Ambito di validità degli impegni

**Problema**

Un criterio decisionale o un vincolo di azione possono valere solo in una fase della sessione.

*Prioritize containment over investigation* è ragionevole durante l'emergenza e controproducente dopo il contenimento. *Operate only on the local machine* potrebbe valere solo in fase di contenimento.

Non è deciso se l'ambito debba essere rappresentato esplicitamente o derivato dallo stato del [[08_Plan]].

**Sezione** — [[05_Decision Criteria]] · [[06_Action Constraints]]

**Perché non è risolvibile ora**

Rappresentare l'ambito richiede di sapere rispetto a quale stato venga valutato, e la relazione tra fasi della sessione e stato del Plan non è definita.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

---

## WQ-13 — Momento del calcolo della Priority

**Problema**

È stabilito che la Priority sia derivata. Non è stabilito quando venga calcolata, né se possa essere memorizzata per la durata di una singola iterazione senza violare il Principio Primitivo/Derivato.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Riguarda il ciclo di esecuzione, non il modello dati.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Media**

**Note** — da decidere contestualmente a WQ-02.

---

## WQ-14 — Rappresentazione della confidenza

**Problema**

Non è deciso se la confidenza di una credenza sia un valore numerico, un insieme ordinato di livelli qualitativi, o una struttura più articolata.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

I test case richiedono che la confidenza sia dichiarata nella risposta, ma non impongono alcuna rappresentazione interna. Manca un requisito discriminante.

**Cosa serve** — progettazione dei campi della **Knowledge Base**, con evidenze da WQ-02 e dalla funzione di Priority

**Priorità** — **Media**

---

## WQ-15 — Input multi-turno dell'utente

**Problema**

La politica di immutabilità del Request Anchor regge finché l'utente interviene una sola volta.

Quando il framework pone una domanda e l'utente risponde a metà sessione, quella formulazione grezza non ha collocazione.

**Sezione** — [[01_Request Anchor]]

**Perché non è risolvibile ora**

I crash test eseguiti non coprono questo scenario. La decisione richiede un caso d'uso dedicato e non va anticipata.

**Cosa serve** — crash test dedicato all'interazione multi-turno · progettazione dell'**Agent**

**Priorità** — **Media**

**Note** — condiziona WQ-19.

---

## WQ-16 — Verifica del rispetto degli Action Constraints

**Problema**

La sezione rappresenta i vincoli ma non li applica. Non è deciso se la verifica competa al Planner, all'Executor, al Workflow Validator o a un componente dedicato.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

È una decisione sull'architettura dei componenti, esterna al perimetro del Workflow.

**Cosa serve** — progettazione di **Planner**, **Executor** e **Workflow Validator**

**Priorità** — **Media**

**Note** — condiziona la struttura interna del vincolo, che deve risultare interrogabile in modo efficiente.

---

## WQ-17 — Verifica della conformità della risposta

**Problema**

Non è deciso chi verifichi che la risposta prodotta soddisfi i requisiti di output, né cosa accada in caso di violazione: rigetto, richiesta di correzione al modello, o annotazione.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

Richiede l'esistenza del consumatore della risposta.

**Cosa serve** — progettazione della **Framework Response** e del **Workflow Validator**

**Priorità** — **Media**

---

## WQ-18 — Ambito temporale dei requisiti di output

**Problema**

Alcuni requisiti valgono per ogni iterazione, altri solo per la risposta finale.

Applicare i secondi ad ogni ciclo produrrebbe un costo cognitivo inutile e violerebbe il Principio della Minimalità di JaSP.

**Sezione** — [[07_Output Constraints]]

**Perché non è risolvibile ora**

Distinguere risposta intermedia e risposta finale richiede che il concetto di conclusione della sessione sia definito.

**Cosa serve** — progettazione della **Framework Response** e della **Human Response**

**Priorità** — **Media**

---

# Priorità Bassa

---

## WQ-19 — Statuto di macro-sezione del Request Anchor

**Problema**

Il Request Anchor è utilizzato solo al bootstrap e dalla Human Response, e sopravvive come sezione autonoma unicamente per la propria politica di mutazione.

Resta da valutare se sia una macro-sezione o un campo privilegiato.

**Sezione** — [[01_Request Anchor]]

**Perché non è risolvibile ora**

Dipende dall'esito di WQ-15: se il Request Anchor diventasse append-only e multi-elemento, lo statuto di sezione sarebbe pienamente giustificato.

**Cosa serve** — risoluzione di **WQ-15**

**Priorità** — **Bassa**

---

## WQ-20 — Origine dell'insieme degli slot

**Problema**

L'insieme degli slot dell'Operational Frame deriva attualmente dalla struttura della sezione Operational Environment di JaSP, creando una tensione con il principio secondo cui il Workflow non replica la forma del protocollo.

**Sezione** — [[04_Operational Frame]]

**Perché non è risolvibile ora**

La coincidenza è oggi accettabile perché Operational Environment è già un frame ad arietà fissa. Il problema si manifesterà solo se il protocollo riorganizzerà quella sezione.

**Cosa serve** — revisione futura di `02_Objects/03_JASP/02_Operational Environment.md`

**Priorità** — **Bassa**

---

## WQ-21 — Partizione interna delle credenze

**Problema**

La V1 tratta uniformemente fatti stabiliti e ipotesi aperte, distinguendoli tramite uno stato.

Non è deciso se serva una separazione strutturale.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

Nessun test case eseguito ha prodotto evidenze che rendano insufficiente la distinzione tramite stato.

**Cosa serve** — progettazione dei campi della **Knowledge Base**

**Priorità** — **Bassa**

---

## WQ-22 — Ipotesi mutuamente esclusive

**Problema**

Quando più ipotesi sono mutuamente esclusive, la conferma di una dovrebbe abbassare la confidenza delle altre.

Non è deciso se la relazione debba essere rappresentata esplicitamente o derivata.

**Sezione** — [[03_Knowledge Base]]

**Perché non è risolvibile ora**

Dipende dalla rappresentazione della confidenza (WQ-14) e dal meccanismo di propagazione (WQ-02).

**Cosa serve** — risoluzione di **WQ-02** e **WQ-14**

**Priorità** — **Bassa**

---

## WQ-23 — Granularità del riferimento all'artefatto

**Problema**

Il Test Case 01 produce riferimenti a livello di intervallo di righe.

Non è stabilito se la granularità sotto il livello di artefatto appartenga all'Artifact Index o alla provenienza della credenza.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

È una decisione di campo su due sezioni, entrambe non ancora progettate a quel livello.

**Cosa serve** — progettazione dei campi di **Artifact Index** e **Knowledge Base**

**Priorità** — **Bassa**

---

## WQ-24 — Artefatti volatili

**Problema**

Un riferimento a un'evidenza non riproducibile ha uno statuto epistemico diverso da un riferimento a un file su disco.

Non è deciso se la differenza appartenga all'Artifact Index o alla credenza che lo referenzia.

**Sezione** — [[02_Artifact Index]]

**Perché non è risolvibile ora**

Nessun test case eseguito ha reso la distinzione operativamente rilevante.

**Cosa serve** — progettazione dell'**Executor** · crash test dedicato

**Priorità** — **Bassa**

---

## WQ-25 — Terminazione della decomposizione

**Problema**

Non esiste alcun limite teorico alla profondità di decomposizione, il che è corretto concettualmente.

Sul piano operativo, nulla impedisce a un framework in difficoltà di decomporre indefinitamente anziché agire.

**Sezione** — [[08_Plan]]

**Perché non è risolvibile ora**

Il criterio di arresto potrebbe appartenere al Plan, ai Decision Criteria o alla funzione di Priority, e la scelta dipende dalla progettazione di quest'ultima.

**Cosa serve** — progettazione del **Planner**

**Priorità** — **Bassa**

---

## WQ-26 — Vincoli impliciti nel dominio

**Problema**

Alcuni vincoli non vengono mai dichiarati perché ovvi al professionista esperto.

Non è deciso se debbano essere generati automaticamente o restare a carico dell'utente.

**Sezione** — [[06_Action Constraints]]

**Perché non è risolvibile ora**

La generazione automatica richiede una base di conoscenza di dominio prevista solo nelle fasi successive della roadmap.

**Cosa serve** — **Knowledge Infrastructure** (Fase 5 della roadmap)

**Priorità** — **Bassa**

---

# Raggruppamenti

Le questioni non sono indipendenti. Sei decisioni architetturali ne chiudono la maggior parte.

| Decisione | Questioni sbloccate |
|---|---|
| **Execution Record · Session Frame** | WQ-01 · WQ-07 · WQ-08 |
| **Planner** | WQ-02 · WQ-09 · WQ-10 · WQ-11 · WQ-12 · WQ-13 · WQ-16 · WQ-25 |
| **Framework Response · Human Response** | WQ-06 · WQ-17 · WQ-18 |
| **Revisione dei principi consolidati** | WQ-03 · WQ-04 |
| **Progettazione dei campi** | WQ-05 · WQ-14 · WQ-19 · WQ-21 · WQ-22 · WQ-23 |
| **Crash test aggiuntivi** | WQ-15 · WQ-24 · WQ-26 |

Il **Planner** è il componente che sblocca il maggior numero di questioni, ma otto delle sue dipendenze non possono essere affrontate prima della decisione su Execution Record e Session Frame.

---

# Osservazioni

Due questioni — **WQ-03** e **WQ-04** — non riguardano informazioni mancanti ma **principi già consolidati** che si rivelano incompleti sotto condizioni particolari.

Vanno trattate diversamente dalle altre: non si risolvono progettando un componente, ma rivedendo una decisione già presa.

---

## Stato del documento

Versione: 1.0

Questioni totali: **26** — Alta: 6 · Media: 12 · Bassa: 8

Questioni risolte: **0**

Aggiornare ad ogni chiusura, mantenendo l'identificatore e modificando esclusivamente lo stato.
