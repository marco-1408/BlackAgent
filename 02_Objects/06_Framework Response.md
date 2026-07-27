# Framework Response — V1.1

---

## Stato

🔒 **Congelata architetturalmente**

Versione: **1.1**

Sostituisce: **Framework Response V1.0**

Origine: consolidamento delle evidenze emerse dagli stress test sul protocollo completo.

---

## Nota di versione

La struttura in cinque macro-sezioni **non è stata falsificata** dagli stress test.

Le modifiche di questa versione riguardano esclusivamente regole, attributi e invarianti.

| # | Modifica | Esito |
|---|---|---|
| F1 | Obbligatorietà delle sezioni | **accolta, riformulata su due livelli** |
| F2 | Provenienza `prior` | **accolta** |
| F3 | Natura descrittiva/normativa | **accolta, con perimetro chiarito** |
| F4 | Stato della lacuna | **accolta, ma ricollocata** — non è una modifica alla Framework Response |
| F5 | Immutabilità fra proiezione e integrazione | **accolta, ma ricollocata** — è un invariante di ciclo |

---

# Parte 1 — Principi consolidati

## 1. Protocollo completo

JaSP e Framework Response costituiscono insieme il contratto con il modello: uno per ciò che riceve, l'altro per ciò che restituisce.

Entrambi progettati attorno alla cognizione del modello, non attorno agli oggetti interni del framework.

## 2. Delta, non stato

La Framework Response trasporta esclusivamente ciò che cambia.

Non è una scelta di efficienza: è **imposto dalla Knowledge Base**, che vieta la cancellazione e pretende che ogni caduta dichiari il proprio motivo. Uno stato completo costringerebbe il framework a dedurre le ritrattazioni, perdendone la motivazione.

## 3. Il modello propone, il framework ammette

L'autorità del framework riguarda **forma, conformità e stato di ingresso**. Mai la verità dell'asserzione.

Quando due asserzioni si contraddicono il framework non decide: ammette entrambe, marca la contraddizione e la riproietta al ciclo successivo.

Il principio **non protegge dalle allucinazioni**. La protezione viene dalla provenienza `model` e dalla revisibilità, che rendono l'errore attribuibile e reversibile — non impedito.

## 4. Producibilità vincolata a parseabilità deterministica

Producibile in modo affidabile dal modello **e** interpretabile dal framework senza inferenza.

Il solo vincolo di producibilità ha un ottimo degenere — il linguaggio naturale libero — che sposterebbe la complessità in un secondo componente stocastico anziché eliminarla.

## 5. Il modello porta l'identità, il framework porta la struttura

Ciò che il modello revisiona va referenziato esplicitamente, tramite riferimenti che JaSP espone e che sono **validi per il ciclo corrente**, assegnati dal Formatter.

Identificatori persistenti del Workflow esposti nel protocollo sono stati respinti: farebbero entrare la forma del modello dati nel protocollo.

## 6. Giustificazione obbligatoria

Ogni revisione e ogni esclusione dichiara il proprio motivo.

## 7. Fallibilità dichiarata

È l'unico oggetto dell'architettura che può arrivare **invalido**, essendo prodotto da un processo stocastico.

Va progettato perché la **validità parziale sia utilizzabile**: una sezione corrotta non invalida l'intera risposta.

## 8. Non bypassa il Workflow

Il vincolo non è che il contenuto non raggiunga l'utente — è inevitabile e desiderabile — ma che non lo raggiunga **scavalcando il Workflow**.

Diversamente l'utente vedrebbe contenuto che il Planner può ancora rifiutare.

## 9. Qualificazione, non impegno *(nuovo — F3)*

Il modello può dichiarare **di che natura** sia ciò che asserisce. Non può dichiarare che il framework debba impegnarvisi.

Qualificare è descrivere una proprietà dell'asserzione. Impegnare è un atto che resta esclusivamente del Planner.

---

# Parte 2 — Cosa la Framework Response non contiene

**Nessun commitment.** Il modello non popola Operational Frame, Action Constraints, Output Constraints né Decision Criteria. Fornisce credenze; l'impegno è del Planner.

Il Principio 9 non indebolisce questa esclusione: un'asserzione qualificata come normativa resta una credenza, e il suo eventuale impegno resta una decisione del Planner.

**Nessuna dichiarazione di completamento.** La Success Condition si valuta contro la Knowledge Base. Il modello fornisce conoscenza, il framework deduce il completamento.

**Nessun contenuto destinato all'utente.** `Human Response = g(Workflow)`.

**Nessun valore derivato.** Priority, ordinamenti, stati di maturità.

**Nessun payload.** Un artefatto entra nell'Artifact Index solo se materializzato, e la materializzazione è un atto del framework.

---

# Parte 3 — Macro-sezioni

## 1. Assertions

**Responsabilità** — trasportare ciò che il modello ritiene di sapere al termine del ragionamento, con giustificazione, confidenza, provenienza e natura.

**Motivazione** — è la ragione d'essere del ciclo.

**Obbligatorietà** — concorre all'invariante di non degenerazione (Parte 4). **Non è incondizionatamente obbligatoria.**

**Destinazione** — [[03_Knowledge Base]], con provenienza `model`.

### Provenienza `prior` *(F2)*

Un'asserzione può poggiare sulla conoscenza di dominio del modello, priva di supporto nello stato corrente.

Nessuno dei cinque valori esistenti la descrive. In particolare **non è `assumed`**: un'assunzione è una convenzione che il framework adotta per procedere ed è specifica del sistema in esame; un prior è contenuto che il modello apporta ed è generico.

Si comportano diversamente sotto evidenza: un'assunzione va **sostituita** appena l'evidenza arriva, un prior va **pesato** contro di essa.

La distinzione è inoltre ciò che rende verificabile il vincolo *"ogni conclusione supportata da evidenza"* del Test Case 01: una conclusione la cui catena di supporto termina in un `prior` **non ha evidenza per costruzione**, e il framework ora può accorgersene.

```
declared · observed · derived · assumed · caused · prior
```

### Natura descrittiva o normativa *(F3)*

Un'asserzione dichiara se descrive uno stato del mondo o esprime un divieto.

**Il problema risolto.** Negli stress test il modello asserisce che il riavvio dei pod distruggerebbe evidenza volatile. È formalmente un'asserzione, operativamente un divieto.

Nessun componente poteva trasformarlo in vincolo: il Planner non possiede conoscenza di dominio, il modello ha il divieto di impegnare. Un'intera categoria di conoscenza — i **vincoli scoperti a runtime** — non aveva alcun percorso legittimo per entrare nello stato del framework.

Lasciarlo credenza non basta: l'Executor consulta esclusivamente gli Action Constraints, il marcatore di rilevanza può nascondere la credenza in un ciclo successivo, e un vincolo va verificato prima di ogni azione, non ri-dedotto ogni volta.

**Il perimetro.** La qualificazione dice *cosa* è l'asserzione. **Non** dice che il framework debba impegnarvisi.

La politica di ammissione di un'asserzione normativa fra gli Action Constraints è una decisione del **Planner** e resta fuori dal perimetro di questa V1. Dipende inoltre da **WQ-03**: un vincolo di sicurezza fondato su un `prior` a confidenza media è precisamente il caso su cui il Principio della Commitment Esplicita non regge.

*Esempio — TC01, ciclo 1*

```
il vettore di compromissione iniziale è bruteforce SSH
  supporto      A#3 (riferimento di ciclo)
  provenienza   observed
  natura        descrittiva
  confidenza    alta
```

---

## 2. Revisions

**Responsabilità** — ciò che il modello non sostiene più, e le alternative valutate senza adottarle. In entrambi i casi con la motivazione.

**Motivazione** — sono due casi della stessa operazione: una credenza esce dallo spazio delle possibilità sostenute, con un motivo.

**Perché le esclusioni.** L'argomento non è la memoria delle ipotesi: è che **l'esclusione è il veicolo del fatto che la fonda**. Quando il modello scarta il phishing perché su quell'host non esiste un mail server, quel fatto è comparso solo nel suo ragionamento e non entrerebbe mai nella Knowledge Base per altra via.

Non memorizziamo ragionamento: catturiamo evidenza altrimenti perduta.

**Il filtro** — un'esclusione entra solo se **dichiara la propria giustificazione**. Una motivata da un fatto sul problema è conoscenza; una motivata dal metodo è ragionamento interno e si autoesclude, perché non produce giustificazioni sul problema.

**Obbligatorietà** — facoltativa.

**Destinazione** — [[03_Knowledge Base]]. Un'esclusione entra come credenza **già ritrattata**, con provenienza `model` e la motivazione. La politica non-monotona lo supporta senza modifiche.

**Perché separata da Assertions** — divergenza dei fallimenti: una revisione dipende da un riferimento valido, un'asserzione no. Condizioni di validità diverse.

---

## 3. Plan Proposals

**Responsabilità** — ciò che il modello ritiene debba cambiare negli obiettivi.

**Motivazione** — senza, il piano resterebbe quello costruito al bootstrap, quando la conoscenza era minima.

**Obbligatorietà** — facoltativa.

**Destinazione** — [[08_Plan]], **attraverso la Knowledge Base**. Per l'Invariante di Stratificazione una proposta entra come credenza — *"il modello ritiene necessario un nuovo obiettivo"* — e solo dopo il Planner decide.

**Relazioni** — il framework verifica le invarianti strutturali del Plan prima di ammettere. È verifica di conformità, non giudizio di merito.

---

## 4. Gaps

**Responsabilità** — ciò che manca al modello per procedere, incluse le domande da rivolgere all'utente nella loro **formulazione naturale**.

**Motivazione** — senza questa sezione l'unica strada per esprimere una lacuna sarebbe una Plan Proposal, che confonde *"non so X"* con *"propongo l'obiettivo di scoprire X"*. La distinzione conta: una lacuna genera un Goal solo se blocca lo Strategic Goal.

**Perché la formulazione naturale.** Quando il framework chiede *"il deploy delle 14:30 era un rollback o un rilascio nuovo?"* e l'utente risponde **"il secondo"**, la risposta è interpretabile solo conoscendo la domanda esatta.

La formulazione non è presentazione: è contesto necessario a interpretare la risposta, e diventa parte della provenienza della credenza che ne deriva.

**Obbligatorietà** — concorre all'invariante di non degenerazione.

**Destinazione** — [[03_Knowledge Base]]; candidato alla generazione di Goal diagnostici in [[08_Plan]].

La destinazione della **formulazione testuale** appartiene a **WQ-15**, insieme al lato speculare del problema — la risposta grezza dell'utente. Sono una coppia e vanno collocate insieme.

**Nota su F4** — lo stato della lacuna non è un attributo della Framework Response. Vedi Parte 5.

---

## 5. Blocks

**Responsabilità** — l'impossibilità di procedere: obiettivo irrealizzabile nei vincoli correnti, ragionamento non completato, contraddizione irrisolvibile.

**Motivazione** — è l'unica protezione contro l'iterazione indefinita.

Un blocco **non è una lacuna**. Una lacuna ha un bersaglio raggiungibile. Un blocco non ha bersaglio entro i vincoli correnti: richiede di rilassare un vincolo, abbandonare un obiettivo o coinvolgere l'utente.

Falliscono in modo diverso: una lacuna ignorata produce un ciclo inefficiente, un blocco ignorato produce un **ciclo infinito**.

**Obbligatorietà** — concorre all'invariante di non degenerazione.

**Destinazione** — controllo del ciclo. È l'unica sezione la cui destinazione primaria non è una sezione del Workflow.

---

# Parte 4 — Obbligatorietà a due livelli *(F1)*

La V1.0 dichiarava `Assertions` incondizionatamente obbligatoria, con unica alternativa `Blocks`.

**Lo stress test ha mostrato che la regola premia la fabbricazione.** Al ciclo 1 di qualunque sessione l'Artifact Index è vuoto e il modello non dispone di dati: non è bloccato, sta raccogliendo informazioni. La risposta corretta è quasi interamente fatta di `Gaps`. Con la regola precedente il modello aveva due sole uscite — dichiarare un blocco inesistente, o asserire ciò che non può sostenere.

La regola era stata derivata dal caso patologico anziché dal caso normale.

Emerge inoltre un'incoerenza con una decisione già presa: se il **Required Output dichiara quali sezioni il framework si attende in questo ciclo**, l'obbligatorietà è per definizione **dinamica** e non può essere cablata nella specifica del protocollo.

## Formulazione consolidata

**Livello 1 — Invariante di protocollo** *(statico, sempre valido)*

> Almeno una fra `Assertions`, `Gaps` e `Blocks` deve essere presente.

Tre modi legittimi di essere produttivi: so qualcosa di nuovo, so cosa mi manca, so che non posso procedere.

**Livello 2 — Aspettativa di ciclo** *(dinamico, dal Required Output)*

> Il Required Output dichiara quali sezioni il framework si attende in questo ciclo e con quale contenuto.

Il livello 1 è un pavimento che garantisce la non degenerazione. Il livello 2 è l'aspettativa contestuale. Non possono essere la stessa regola.

---

# Parte 5 — Modifiche ricollocate

Due delle cinque modifiche emerse dagli stress test **non appartengono a questo documento**.

## F4 — Stato della lacuna

**Accolta, ma non è una modifica alla Framework Response.**

Il problema è reale: la lacuna sulla natura del deploy viene riemessa ad ogni ciclo perché JaSP non comunica al modello che è già stata posta all'utente e attende risposta.

Ma il flusso corretto è: il **framework** assegna lo stato alla lacuna quando la registra, e **JaSP** lo proietta. Il modello non riemetterebbe una lacuna che vede marcata come pendente.

La Framework Response non deve trasportare nulla di nuovo.

**Destinazione della modifica**

- [[03_Knowledge Base]] — le lacune acquisiscono uno stato tipizzato: *aperta e colmabile dal framework*, *aperta e in attesa di input esterno*, *chiusa*. È l'estensione della disciplina già applicata alle credenze, che hanno stati tipizzati mentre le lacune no;
- **JaSP** — lo stato viene proiettato.

*Nota sulla natura della lacuna*: una lacuna entra nella Knowledge Base come credenza della forma *"X non è noto"* — una proposizione con valore di verità sulla propria ignoranza. È la stessa mossa riflessiva già adottata per il Goal Graph, e non richiede alcuna struttura nuova.

## F5 — Immutabilità fra proiezione e integrazione

**Accolta, ma è un invariante di ciclo.**

I riferimenti sono validi per il ciclo corrente. Il Planner deve poter ricostruire la mappa `riferimento → elemento` prodotta dal Formatter, il che richiede che il Workflow non sia cambiato nel frattempo.

> Il Workflow non muta fra la proiezione di JaSP e l'integrazione della Framework Response.

Oggi vale per costruzione — writer unico, ciclo sequenziale, Executor successivo all'integrazione. L'invariante non aggiunge vincoli: **documenta una proprietà esistente** perché non venga infranta inconsapevolmente, tipicamente introducendo esecuzione parallela.

**Destinazione della modifica** — [[00_Workflow Overview]], sezione sugli invarianti di ciclo.

L'alternativa considerata — memorizzare la mappa accanto a JaSP — è stata scartata: introdurrebbe uno stato transitorio da collocare e non eliminerebbe comunque il problema delle credenze ritrattate nel frattempo.

---

# Parte 6 — Verifica strutturale

La V1.0 segnalava un punto di attacco: **quattro sezioni su cinque hanno come destinazione la Knowledge Base**. Se fosse ridondanza, la partizione andrebbe rifatta.

L'attacco non riesce. Applicando il criterio di partizione già adottato per il Workflow:

| Sezione | Condizione di validità | Modo di fallire |
|---|---|---|
| Assertions | nessun riferimento richiesto | credenza falsa, correggibile |
| Revisions | riferimento valido obbligatorio | riferimento pendente, inutilizzabile |
| Plan Proposals | riferimento valido + invarianti del Plan | violazione strutturale |
| Gaps | nessun riferimento richiesto | Goal inutile, o domanda mancata |
| Blocks | nessun riferimento richiesto | **ciclo infinito** |

Cinque condizioni di validità distinte, cinque modi di fallire distinti.

La destinazione comune non è ridondanza: è la conseguenza diretta dell'Invariante di Stratificazione, per cui **ogni** informazione proveniente dal modello entra come credenza prima di poter diventare qualsiasi altra cosa.

L'aggiunta della natura normativa non introduce una sesta destinazione: la credenza va comunque nella Knowledge Base, e l'eventuale impegno è un atto successivo del Planner.

**Nessun problema strutturale emerso. La partizione in cinque macro-sezioni è congelata.**

---

# Parte 7 — Congelamento

## Cosa è congelato

- le cinque macro-sezioni e i loro confini;
- i nove principi progettuali;
- le cinque esclusioni;
- l'obbligatorietà a due livelli;
- la tassonomia della provenienza a sei valori;
- la qualificazione descrittiva/normativa come attributo, non come sezione.

Riaprire uno di questi punti richiede un'evidenza da stress test, non un'argomentazione.

## Cosa resta da validare con i componenti successivi

| Aspetto | Bloccato su | Questione |
|---|---|---|
| Politica di ammissione delle asserzioni normative | **Planner** + WQ-03 | quando un'asserzione normativa diventa Action Constraint |
| Consumatore dei `Blocks` ed escalation | **Agent** | FQ-05 |
| Destinazione della formulazione naturale | **Execution Record** / **Session Frame** | WQ-15 · FQ-01 |
| Granularità delle Plan Proposals | **Planner** | FQ-02 — una ristrutturazione è intrinsecamente multi-nodo |
| Unità di fallimento della validità parziale | **Planner** | FQ-03 — sezione o singolo elemento |
| Auto-revisione nello stesso ciclo | **Planner** | FQ-04 |
| Contraddizione invisibile per selezione di rilevanza | **JaSP Formatter** | FQ-06 |
| Espressività effettiva del Required Output | **Planner** | la derivazione regge sui casi testati |

## Nota sul JaSP Formatter

Il Formatter ha ormai quattro responsabilità: join sul commitment link, assegnazione dei riferimenti di ciclo, selezione di rilevanza, proiezione dello stato epistemico.

**Non è più un serializzatore.** La sua specifica va scritta prima che diverga, ed è probabilmente il documento più urgente dopo la decisione su Execution Record e Session Frame.

---

## Stato del documento

Versione: 1.1 — **congelata architetturalmente**

Cinque macro-sezioni · nove principi · sei questioni aperte · due modifiche ricollocate.

Le revisioni successive riguarderanno esclusivamente i campi interni.
