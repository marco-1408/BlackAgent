
# Agent

---

## Stato

🔒 **Interfaccia architetturale congelata**

Versione: **1.0**

Tipo: **componente**

Determinismo: **deterministico**

Questioni aperte: **CQ-01**

---

# Definizione

## Ruolo

> Quale componente deve essere eseguito ora, dato l'esito del precedente?

L'Agent è l'unico orchestratore del framework.

Decide quale componente invocare, in quale momento, sulla base dell'esito restituito dal componente precedente.

Non svolge il lavoro dei componenti che coordina.

---

## Domanda Architetturale

> Chi governa il flusso di esecuzione senza partecipare al dominio del problema?

---

## Input

- **Request**, ricevuta dall'esterno del framework
- **Outcome**, restituito da ogni componente al termine della propria esecuzione

---

## Output

- invocazione del componente successivo
- terminazione del ciclo

L'Agent **non produce alcun oggetto**.

---

# Responsabilità

L'Agent è responsabile esclusivamente della **sequenza di esecuzione**.

## È responsabile di

- ricevere la Request dall'esterno e consegnarla al primo componente;
- invocare i componenti nell'ordine determinato dalla funzione di transizione;
- riconoscere l'Outcome restituito e derivarne l'invocazione successiva;
- rilevare i loop di controllo;
- terminare il ciclo.

## Non è responsabile di

- costruire o modificare alcun oggetto del framework;
- interpretare il dominio del problema;
- valutare la correttezza del lavoro svolto dai componenti;
- decidere il contenuto di ciò che i componenti producono;
- rilevare i loop semantici, che appartengono al dominio.

---

# Motivazione progettuale

## Perché esiste

Il flusso di esecuzione è una responsabilità che **esiste comunque**.

Se non fosse centralizzata, ogni componente dovrebbe conoscere i propri successori e decidere autonomamente cosa invocare. La logica di orchestrazione non sparirebbe: sarebbe distribuita nell'intero framework, con accoppiamento diffuso e nessun punto in cui il flusso sia leggibile per intero.

Centralizzarla non elimina l'accoppiamento — l'Agent conosce tutti i componenti — ma lo rende **esplicito, unico e testabile**.

## Perché non è assorbibile dal Planner

Il candidato naturale all'assorbimento è il Planner: è già il componente che ragiona, decide e conosce lo stato.

Non regge. Il Planner legge e scrive lo stato persistente. Se controllasse anche il flusso, deciderebbe **quando fermare il proprio lavoro** — giudice del proprio operato, esattamente come il Workflow Validator rispetto alla propria scrittura.

L'orchestrazione richiede un componente che **non abbia interessi nel dominio**. È una proprietà che il Planner non può avere per costruzione.

## Perché il fallimento è di natura diversa

Ogni altro componente che sbaglia produce un artefatto sbagliato, e un validatore può accorgersene.

L'Agent può rompere il framework lasciando **ogni oggetto perfettamente valido**. Nessuna validazione di stato lo rileva, perché nessuno stato è malformato.

Questa proprietà non è un dettaglio: determina il vincolo principale del componente. Un fallimento invisibile può essere reso rilevabile **solo** rendendolo esaustivamente testabile, e ciò richiede che la funzione di transizione sia totale su un dominio finito.

---

# Invariante

> **L'Agent non legge né scrive lo stato persistente del framework.**

Il divieto riguarda Workflow, Execution Record, Artifact e ogni oggetto persistito.

## Cosa non vieta

- ricevere la Request e consegnarla come argomento, senza persisterla;
- mantenere stato locale di orchestrazione — contatore di ciclo, storico degli Outcome recenti — che è effimero e non è stato del framework.

## Perché è un invariante e non una preferenza

Applicando il criterio dei tre test:

**Tentazione** — massima, su due fronti. Per decidere se iterare ancora sarebbe comodo controllare da sé se lo Strategic Goal è soddisfatto. Per rilevare un loop sarebbe naturale leggere l'Execution Record. Sono due archi che qualsiasi implementatore disegnerebbe senza pensarci.

**Danno** — leggere lo stato significa interpretarlo, e interpretare lo stato del dominio è il lavoro dei componenti. L'Agent diventerebbe un secondo decisore e il suo Ruolo sarebbe falso.

**Coerenza apparente** — un arco di lettura dal Workflow all'Agent non rompe nulla di visibile. Il diagramma resterebbe plausibile e sbagliato.

## Conseguenze già registrate

**La creazione del Workflow non appartiene all'Agent.** Era stata inizialmente attribuita a lui; l'invariante la esclude. Non è una scelta separata, è un'istanza del divieto.

**L'Agent è quasi isolato nel grafo degli oggetti.** Tocca un solo oggetto, la Request, e solo in transito. L'isolamento visivo nel diagramma **è** l'invariante reso visibile.

**Il rilevamento dei loop si partiziona.** Il loop di controllo — lo stesso Outcome ripetuto N volte — è rilevabile da un contatore locale. Il loop semantico — il framework riesplora le stesse ipotesi — è di dominio e appartiene al Planner. L'Agent rileva che sta girando a vuoto; non può sapere perché, ed è corretto che non possa.

---

# Protocollo di orchestrazione

## Funzione di transizione

```
(componente, outcome)  →  componente successivo
```

L'Agent sa sempre quale componente ha invocato. La decisione è quindi sempre presa sulla **coppia**, mai sull'Outcome isolato.

Ne segue che il medesimo Outcome restituito da componenti diversi può instradare diversamente, ed è corretto che lo faccia: sono situazioni diverse.

### Proprietà richieste

- **totale** — ogni coppia ammissibile ha esattamente un successore;
- **finita** — il dominio è enumerabile;
- **esaustivamente testabile** — conseguenza delle prime due.

Queste proprietà non sono opzionali: sono l'unica difesa contro un fallimento che non lascia traccia.

---

## Outcome

L'Outcome è il valore che ogni componente restituisce all'Agent al termine dell'esecuzione.

    1)  L'Outcome è l'unica informazione che un componente restituisce   
        all'Agent per permettergli di decidere il passo successivo senza            leggere il Workflow.
     2)  la minima informazione necessaria per permettere il routin
     3)  È effimero
     4) non viene persistito 
     5) ### È il minimo indispensabile.
        Se è troppo povero ==> Agent deve leggere il Workflow.
          Se è troppo ricco ==> Planner ha già deciso il routing.

È nato perché avete imposto un vincolo fortissimo:

> Agent non può leggere il Workflow.

### Natura

L'Outcome è **effimero**. Viene prodotto, consumato dall'Agent nell'istante successivo, e cessa di esistere.

Non è un oggetto del framework. Il criterio che lo distingue dalla Framework Response — anch'essa effimera — è netto: **la Framework Response diventa stato, l'Outcome mai**.

Non viola la Single Source of Truth: SSOT vieta la duplicazione dello stato persistito, non la trasmissione transitoria.

### Vocabolario

Il vocabolario è **locale al componente** e **chiuso**.

Locale, perché la decisione è presa sulla coppia: un vocabolario globale non aggiungerebbe nulla. Ciò che appare globale è semplicemente l'insieme degli Outcome la cui gestione non dipende dal mittente — tipicamente il fallimento tecnico del componente. Non è un secondo meccanismo: è una riga che si ripete identica in ogni sezione della tabella.

Chiuso, perché un vocabolario aperto renderebbe la funzione di transizione non enumerabile, quindi non testabile.

### Criterio di legittimità

> Un Outcome è legittimo **se e solo se** l'Agent non potrebbe calcolarlo senza leggere lo stato persistente.

Il criterio morde da due lati.

**Troppo povero** — l'Agent dovrebbe leggere lo stato per instradare, violando il proprio invariante, oppure delegare la lettura a un altro componente, che a quel punto orchestrerebbe al suo posto.

**Troppo ricco** — l'Outcome conterrebbe la decisione anziché la premessa, e il componente avrebbe orchestrato.

Il punto di equilibrio è la **proiezione minima dello stato necessaria al routing**. Il vocabolario esiste perché l'Agent è cieco sullo stato, e il suo contenuto è esattamente ciò che quella cecità gli sottrae.

**Filtro aggiuntivo** — un Outcome che l'Agent può derivare da solo non va trasmesso. Un Outcome che non discrimina fra almeno due decisioni diverse non si è guadagnato il posto.

### Vincolo di formulazione

> Un Outcome può **caratterizzare l'esito**. Non può mai **nominare un componente**.

Il contenuto di dominio nell'Outcome è **necessario, non tollerato**: senza, l'Agent cieco sullo stato non potrebbe instradare nulla.

Ciò che è vietato è codificare la decisione di routing anziché la premessa che la fonda.

**Test di rinomina** — se si rinominassero tutti i componenti, l'Outcome avrebbe ancora senso?

**Test di conferma** — più di un componente potrebbe legittimamente gestire questo Outcome? La domanda è controfattuale: se per costruzione uno solo può gestirlo, è un'istruzione di routing camuffata.

|Candidato|Esito|
|---|---|
|esito di controllo generico (terminato, errore, bloccato)|legittimo — caratterizza|
|_il Goal corrente richiede nuova osservazione_|legittimo — fatto sul Goal|
|_il Goal corrente richiede esecuzione_|**rifiutato** — sinonimo del componente|
|_è necessaria una validazione_|**rifiutato** — prescrive|
|_ho modificato il Workflow_|**rifiutato** — sempre vero, non discrimina|
|_chiama l'Executor_|**rifiutato** — nomina un componente|

Il componente fornisce la **premessa**. L'Agent applica la **regola**. La mappatura premessa → componente è l'orchestrazione, e resta interamente nell'Agent.

---

# Relazioni

## Con la Request

L'Agent è il primo componente interno a ricevere la Request.

La riceve dall'esterno e la consegna al componente successivo **come argomento**, senza mai persisterla.

È l'unico oggetto che l'Agent tocca, e lo tocca in transito.

## Con tutti i componenti

L'Agent invoca ogni componente e ne riceve l'Outcome.

Questa relazione è **rappresentata dalla funzione di transizione, non da archi nel diagramma**: la tabella è la rappresentazione autoritativa del flusso di controllo, ed è completa, finita e testabile. Disegnare le invocazioni sarebbe una copia lossy e faticosa da mantenere.

## Con lo stato persistente

**Nessuna.** È l'invariante del componente.

---

# Principi architetturali applicabili

## Principio della Responsabilità Singola

L'Agent possiede una sola responsabilità: la sequenza di esecuzione.

Un solo invariante non è una lacuna: è la conseguenza del fatto che il componente fa una cosa sola. Un componente che accumula quattro o cinque invarianti è un componente che fa troppo.

## Principio della Separazione fra Controllo e Dominio

Chi governa il flusso non partecipa al dominio. Chi partecipa al dominio non governa il flusso.

## Principio della Testabilità Esaustiva

Un fallimento che non lascia traccia può essere reso rilevabile solo rendendolo esaustivamente testabile.

Da qui la chiusura del vocabolario e la totalità della funzione di transizione.

## Principio della Premessa e della Regola

Un componente comunica ciò che è accaduto. L'orchestratore decide cosa farne.

---

# Sezioni ancora aperte

## Vocabolario degli Outcome

**Non progettato.**

Sono fissati la natura, la località, la chiusura, il criterio di legittimità e il vincolo di formulazione. **Non è fissato l'insieme concreto dei valori.**

Il vocabolario può essere completato solo progettando i componenti che lo popolano: ogni componente contribuisce con i propri Outcome, e nessuno di essi — a parte l'Agent — è ancora progettato.

## Tabella di transizione

**Non progettata.**

Sono fissate le proprietà richieste — totale, finita, esaustivamente testabile. Non è fissato alcun contenuto, che dipende interamente dal vocabolario.

## CQ-01 — Ammissione della Request

**Non assegnata.**

Non ogni Request merita un Workflow. Una richiesta puramente informativa può essere servita senza stato persistente, e produrre un JaSP con la maggior parte delle sezioni vuote violerebbe il Principio di Efficienza Cognitiva.

L'invariante dell'Agent non gli vieta di leggere la Request. Ma decidere se una richiesta _meriti_ un Workflow richiede di capire cosa la richiesta chieda, che è ragionamento semantico e non instradamento.

Tre strade, tutte aperte:

- l'Agent giudica, e la separazione fra controllo e dominio è contaminata;
- il Planner giudica e riporta un Outcome, al costo di un bootstrap sprecato quando la risposta è negativa;
- l'ammissione è una responsabilità ancora senza nome.

**Questa questione va tenuta visibile.** In sua assenza l'ammissione verrebbe attribuita all'Agent per inerzia, essendo il primo componente a vedere la Request.

## Terminazione del ciclo

**Parzialmente aperta.**

È stabilito che la terminazione sia una decisione dell'Agent e che debba fondarsi su un Outcome.

Non è stabilito quale componente produca l'Outcome che la determina, né su quale base. La risposta dipende dalla progettazione del Planner.

---

# Cosa manca per un congelamento pieno

L'interfaccia architetturale è congelata. Il componente **non lo è**, e la differenza va dichiarata.

Tre elementi sono indispensabili e nessuno dipende da decisioni ancora da prendere sull'Agent:

1. **il vocabolario degli Outcome** — richiede la progettazione degli altri componenti;
2. **la tabella di transizione** — richiede il vocabolario;
3. **l'assegnazione di CQ-01** — richiede almeno il Planner.

Tutti e tre dipendono da componenti non ancora progettati. Nessuno può essere anticipato senza inventare.

Ciò che è congelato — ruolo, invariante, criteri, vincoli, modo di fallire — è sufficiente a progettare gli altri componenti **sapendo cosa l'Agent si attende da loro**, che è la funzione di questo documento nella progettazione.

---

## Stato del documento

Versione: 1.0

Interfaccia congelata · tre sezioni aperte · una questione non assegnata (CQ-01)

Le revisioni successive riguarderanno esclusivamente il vocabolario degli Outcome e la tabella di transizione, che cresceranno insieme agli altri componenti.