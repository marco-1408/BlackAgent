# Knowledge Base

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Epistemico**

---

# Definizione

## Scopo

Rappresentare l'insieme aperto delle credenze del framework.

Ogni credenza porta con sé la propria **provenienza**, la propria **confidenza**, il proprio **stato di validazione** e il proprio **insieme di supporto**.

La Knowledge Base include le ipotesi con il loro stato: aperte, confermate, ritrattate con motivazione.

La Knowledge Base **non contiene impegni**.

Contiene ciò che il framework crede, non ciò su cui il framework ha deciso di agire.

---

## Domanda Architetturale

> Cosa crede il framework, con quanta forza, e sulla base di cosa?

---

## Input

- Interpretazione della Request al bootstrap
- Framework Response, integrata dal Planner ad ogni iterazione
- Interpretazione degli artefatti prodotti dall'Executor

---

## Output

- Giustificazione per ogni elemento dello strato impegnato, tramite commitment link
- Unknown aperti, che concorrono al Required Output derivato

---

# Responsabilità

La Knowledge Base è responsabile esclusivamente della rappresentazione delle credenze e della loro revisione.

Non è responsabile di:

- decidere su quali credenze il framework debba agire;
- rappresentare vincoli, obiettivi, criteri decisionali o caratterizzazioni operative;
- conservare evidenze materiali;
- produrre nuova conoscenza.

La generazione di nuova conoscenza è responsabilità del modello e dell'Executor.

La Knowledge Base ne rappresenta esclusivamente l'esito.

---

# Motivazione progettuale

## Il nucleo epistemico

La Knowledge Base è l'unico luogo del Workflow in cui avviene la **revisione non-monotona**.

Ovunque altrove l'aggiornamento è additivo o sostitutivo. Qui una credenza può perdere confidenza, essere contraddetta, essere ritrattata — senza sparire.

Questa proprietà non è un dettaglio implementativo: è ciò che rende BlackAgent capace di operare sotto conoscenza incompleta, che è la tesi centrale del framework.

## Il problema delle ipotesi write-only

Il Required Output di ogni test case richiede `Rejected hypotheses`.

Se il modello le produce, il Planner le scrive e il framework non le restituisce mai, esse sono **write-only**: raccolte e sepolte. All'iterazione successiva il modello riesplora i medesimi vicoli ciechi, e il framework entra in un ciclo che nessun componente è in grado di rilevare.

Il **Test Case 04** rende il requisito esplicito: la ricostruzione dell'intero percorso professionale, ipotesi scartate incluse, è l'obiettivo stesso della sessione.

Una credenza ritrattata deve quindi restare rappresentata, con la propria motivazione di caduta.

## Il supporto tra credenze

Nel **Test Case 01** emerge una credenza sullo scostamento dell'orologio dell'host rispetto al firewall.

Questa credenza non riguarda l'incidente: riguarda l'**affidabilità di un artefatto**, e invalida retroattivamente l'interpretazione temporale di ogni credenza derivata da quei timestamp.

È rappresentabile soltanto se l'insieme di supporto di una credenza può referenziare **altre credenze**, e non esclusivamente artefatti.

Questa è la proprietà che permette alla revisione di propagarsi anziché fermarsi al primo livello.

## Perché è l'unico mediatore

Per l'**Invariante di Stratificazione** definito in [[00_Workflow Overview]], nessuna sezione dello strato impegnato può referenziare direttamente lo strato ancorato.

Ogni informazione che entra nel Workflow diventa quindi prima una credenza, e solo dopo eventualmente un impegno.

Questo vale anche per ciò che l'utente dichiara esplicitamente: *"l'utente ha dichiarato X"* è una credenza con provenienza `request` e confidenza alta ma non certa, poiché il parsing può sbagliare e l'utente può ricordare male.

Una sola regola, nessuna eccezione, nessun percorso privilegiato.

---

# Politica di mutazione

**Revisionabile non-monotona.**

## Operazioni ammesse

- aggiunta di una nuova credenza;
- aggiornamento della confidenza di una credenza esistente;
- aggiornamento dello stato di validazione;
- ritrattazione di una credenza, con motivazione esplicita;
- estensione dell'insieme di supporto.

## Operazioni vietate

- **cancellazione di una credenza**, in qualunque circostanza;
- ritrattazione silenziosa, priva di motivazione;
- modifica della provenienza di una credenza già registrata.

## Sulla non cancellazione

Una credenza falsa non è un errore da rimuovere.

È uno stato epistemico attraversato dal framework, e la sua registrazione è ciò che impedisce di riattraversarlo.

---

# Relazioni

## Con lo Strato Ancorato

La Knowledge Base referenzia [[01_Request Anchor]] e [[02_Artifact Index]] come valori di provenienza.

La relazione è unidirezionale.

## Con lo Strato Impegnato

La Knowledge Base è referenziata da **tutte** le sezioni dello strato impegnato tramite commitment link:

- [[04_Operational Frame]]
- [[05_Decision Criteria]]
- [[06_Action Constraints]]
- [[07_Output Constraints]]
- [[08_Plan]]

La Knowledge Base **non conosce** gli impegni che la referenziano.

La propagazione — il crollo di confidenza di una credenza che marca come da rivedere gli impegni collegati — è una derivazione, non uno stato persistito, in ottemperanza al **Principio Primitivo/Derivato**.

## Con l'Execution Record

Lo stato corrente del mondo appartiene alla Knowledge Base.

L'**atto** che lo ha prodotto — *"all'iterazione 2 è stata isolata l'interfaccia eth0"* — appartiene all'Execution Record.

La distinzione è emersa dal **Test Case 03**: quando il framework modifica il mondo, tre domande diverse ricevono tre risposte da tre luoghi diversi.

| Domanda | Risposta |
|---|---|
| Qual è lo stato attuale? | Knowledge Base, provenienza `caused` |
| Cosa abbiamo fatto e quando? | Execution Record |
| Cosa dobbiamo ripristinare? | derivata: vincolo di reversibilità applicato alle credenze `caused` ancora vere |

---

# Principi architetturali applicabili

---

## Principio della Conoscenza Corrente

La Knowledge Base rappresenta la migliore conoscenza disponibile nel momento corrente.

Può essere incompleta.

Può contenere credenze contraddittorie, purché la contraddizione sia rappresentata.

---

## Principio della Provenienza Epistemica

Ogni credenza dichiara da dove proviene e con quale grado di affidabilità.

La provenienza **epistemica** — chi lo sa, quanto è affidabile, quando è stato osservato, cosa lo contraddice — è proiettabile in JaSP.

La provenienza **tecnica** — quale componente ha scritto il record, quando è stato persistito — resta interna al Workflow.

Questa distinzione è emersa dall'analisi architetturale iniziale e sostituisce la separazione più grossolana tra "conoscenza" e "metadata".

---

## Principio della Revisione Tracciabile

Nessuna credenza viene rimossa.

Una credenza che cade viene ritrattata, e la ritrattazione dichiara il motivo della caduta.

---

## Principio della Stratificazione

La Knowledge Base costituisce lo **Strato Epistemico** ed è l'unico mediatore tra lo strato ancorato e lo strato impegnato.

---

## Principio della Commitment Esplicita

La Knowledge Base è il lato passivo del principio: contiene le credenze che gli impegni referenziano.

Non registra gli impegni.

---

# Questioni aperte

---

## 1. Partizione interna

Il **Test Case 05** mantiene quattro ipotesi concorrenti sul medesimo fenomeno.

La V1 le tratta uniformemente, distinguendole dai fatti stabiliti tramite uno stato.

Se fatti e ipotesi richiedano una separazione strutturale anziché uno stato è una questione di campo, da affrontare nella revisione dedicata.

---

## 2. Rappresentazione della confidenza

Non è ancora deciso se la confidenza sia un valore numerico, un insieme ordinato di livelli qualitativi, o una struttura più articolata.

Il **Test Case 03** richiede che la confidenza sia dichiarata nella risposta; non impone una rappresentazione interna.

---

## 3. Propagazione della revisione

È stabilito che la propagazione sia derivata e non persistita.

Non è stabilito **quando** venga calcolata, né se una credenza il cui supporto è interamente ritrattato debba cadere automaticamente o richiedere un atto esplicito.

La risposta influisce direttamente sulle responsabilità del Planner e va decisa prima della sua progettazione.

---

## 4. Ipotesi concorrenti e mutua esclusione

Quando più ipotesi sono mutuamente esclusive, la conferma di una dovrebbe abbassare la confidenza delle altre.

Se questa relazione debba essere rappresentata esplicitamente o derivata non è ancora deciso.

---

## Stato della sezione

Versione: 0.1 (Draft)

Ruolo di mediatore unico, politica non-monotona e divieto di cancellazione sono considerati stabili.

La struttura interna della credenza è interamente da progettare.
