# Cognitive Bootstrap System

---

## Stato

🔄 **Draft**

Versione: **0.1**

Tipo: **componente di supporto alla progettazione**

Collocazione proposta: `00_Meta/`

---

# Il problema

Un assistente che riprende BlackAgent senza memoria delle conversazioni precedenti dispone del solo repository.

Il problema non è trovare le informazioni: la documentazione è ordinata e la ricerca semantica funziona.

Il problema è che **la documentazione descrive le decisioni ma non le protegge**.

---

## I tre modi in cui il cold start fallisce

**1. Leggo la documentazione e le credo, senza sapere perché dice ciò che dice**

Trovo scritto che nella Knowledge Base la cancellazione è vietata. In assenza della motivazione, lo interpreto come una convenzione di audit e lo rilasso per efficienza.

Ho appena distrutto la capacità di revisione non-monotona del framework, in perfetta buona fede.

**2. Non distinguo ciò che è deciso da ciò che è in discussione**

Se ogni documento è `Draft v0.1`, tratto tutto come negoziabile e riapro decisioni chiuse.

**3. Ripropongo alternative già scartate**

È il fallimento più costoso e più probabile.

Nella progettazione del Workflow sono state considerate e respinte, con motivazione, almeno queste ipotesi:

- il Workflow come Knowledge Model anziché come modello di stato;
- la partizione del Workflow in corrispondenza 1:1 con le sezioni JaSP;
- V0 e V1 come due stati distinti dell'istanza;
- la persistenza della Priority nel Goal Node;
- il Required Output come sezione autonoma;
- il Persistent Context come secondo ingresso del JaSP Formatter.

Nessuna di queste esclusioni è registrata in un luogo dove un assistente cold-start la incontri **prima** di riproporla.

Tutte sono ipotesi ragionevoli. È esattamente per questo che verranno riproposte.

---

## Osservazione strutturale

> Il repository di BlackAgent soffre dello stesso problema che BlackAgent è stato progettato per risolvere.

Le ipotesi scartate sono **write-only**: prodotte durante la progettazione, mai restituite a chi riprende il lavoro.

I documenti sono impegni **privi di commitment link**: affermano una decisione senza referenziare la credenza che la giustifica.

La conoscenza è **priva di provenienza epistemica**: non distingue ciò che è stato validato da crash test da ciò che è stato assunto.

Questo non è un parallelo retorico. Significa che il sistema di bootstrap **non richiede principi nuovi**: applica alla documentazione l'architettura già validata per il Workflow.

| Workflow | Documentazione |
|---|---|
| Knowledge Base con provenienza | decisioni con evidenza e motivazione |
| Ipotesi ritrattate mai cancellate | alternative scartate registrate |
| Commitment link | ogni documento referenzia la decisione che lo giustifica |
| Artifact Index | riferimenti a crash test e test case, non contenuti inline |
| `JASP = f(Workflow)` | **il payload di bootstrap è generato, non mantenuto** |
| Ignoranza tipizzata | questioni aperte esplicite — già presente come `99_Workflow Open Questions` |
| Scheletro fisso | struttura identica in ogni documento, posizione prevedibile |

---

# Analisi: cosa serve davvero al bootstrap

Il criterio non è l'importanza dell'informazione, ma la **conseguenza della sua assenza nei primi minuti di lavoro**.

---

## Indispensabile prima di scrivere qualunque cosa

| Informazione | Cosa succede se manca |
|---|---|
| Cosa è il progetto, in tre frasi | inquadro male ogni richiesta successiva |
| Gli invarianti portanti | li violo senza accorgermene |
| La mappa degli oggetti e delle loro relazioni | colloco l'informazione nella sezione sbagliata |
| Cosa è congelato e cosa è aperto | riapro decisioni chiuse o tratto come stabile ciò che non lo è |
| Le alternative già scartate | le ripropongo |
| Dove si trova tutto il resto | leggo troppo, o leggo la cosa sbagliata |

Sei voci. Nessuna comprimibile: ognuna corrisponde a un fallimento osservabile.

---

## Recuperabile su richiesta

- specifiche dei campi;
- test case e crash test in forma integrale;
- motivazioni estese delle decisioni non toccate dal lavoro corrente;
- roadmap e fasi future;
- storia dell'evoluzione dei documenti.

---

## Il criterio discriminante

> Va nel payload di bootstrap ciò la cui assenza produce un **errore silenzioso**.
> Va nel recupero su richiesta ciò la cui assenza produce una **domanda**.

Se l'assenza di un'informazione mi porta a chiedere, il sistema funziona.

Se mi porta ad assumere, il sistema ha fallito.

---

# Architettura a livelli

L'errore da evitare è progettare un unico artefatto. Orientarsi e lavorare sono due attività con esigenze opposte: la prima richiede compressione, la seconda precisione.

```
L0   Bootstrap Payload        sempre caricato       ~2.000 token
L1   Decision Record          su area di lavoro     ~200 token/decisione
L2   Documenti di sezione     su richiesta          già esistenti
L3   Evidenze                 su validazione        test case, crash test
L4   Contesto storico         raramente             roadmap, Future, diagrammi
```

Il bootstrap carica **esclusivamente L0**. Tutto il resto è indirizzabile.

---

## L0 — Bootstrap Payload

**Budget: 2.000 token.** Il vincolo è progettuale, non indicativo: un payload che cresce diventa un documento che si scorre invece di leggere, e un documento scorso produce gli stessi errori di uno assente.

**Contenuto**

1. **Identità** — cosa è BlackAgent, in tre frasi
2. **Invarianti portanti** — 5–7 principi, non tutti quelli esistenti. Solo quelli la cui violazione corrompe l'architettura anziché peggiorarla
3. **Mappa degli oggetti** — Workflow, JaSP, componenti, e le relazioni fondamentali
4. **Stato di congelamento** — cosa è consolidato, cosa è in discussione, cosa non esiste ancora
5. **Anti-pattern** — una riga per alternativa scartata, con riferimento alla decisione
6. **Mappa di recupero** — dove chiedere cosa

**Cosa L0 non contiene**

Motivazioni estese, campi, esempi, roadmap, storia.

Contiene **puntatori** alle motivazioni, non le motivazioni.

---

## L1 — Decision Record

È il livello che oggi non esiste, e il più importante.

Ogni decisione architetturale registra:

```
ID              D-nn, stabile, mai riassegnato
Decisione       cosa è stato deciso, in una frase
Alternative     cosa è stato considerato e respinto
Motivazione     perché, in due o tre frasi
Evidenza        crash test, test case o analisi che l'ha prodotta
Condizione      cosa dovrebbe accadere per riaprirla
Documenti       quali file dipendono da questa decisione
```

**Il campo `Condizione` è ciò che distingue questo formato da un changelog.**

Non dichiara una decisione definitiva: dichiara **sotto quali condizioni smette di valere**. È verificabile, e trasforma una decisione da dogma in ipotesi con criterio di falsificazione.

Esempio di forma:

```
D-07  La Priority non è persistita nel Plan

Alternative   persistenza nel Goal Node, ricalcolo pigro con cache
Motivazione   ricalcolata ad ogni iterazione; persisterla introduce
              invalidazione dentro la source of truth, invisibile
              ai validatori di schema
Evidenza      analisi primitivo/derivato · crash test TC03
Condizione    riaprire se il costo di ricalcolo diventasse dominante
              rispetto al ciclo, misurato e non stimato
Documenti     08_Plan · 05_Decision Criteria
```

---

## L2, L3, L4

Già esistenti. Non richiedono modifiche di contenuto, ma acquisiscono front-matter (sezione successiva).

---

# Generazione anziché manutenzione

Un payload di bootstrap scritto a mano è un **secondo modello della verità** che diverge dal primo.

È esattamente il problema che l'architettura Workflow/JaSP evita: JaSP non diverge dal Workflow perché viene **rigenerato**, non aggiornato.

> **L0 = f(repository)**

Stessa disciplina, stessa garanzia. La divergenza diventa impossibile per costruzione anziché dipendere dalla disciplina di chi scrive.

---

## Meccanismo

Ogni documento acquisisce front-matter YAML:

```yaml
---
id: WF-03
titolo: Knowledge Base
livello: L2
oggetto: Workflow
stato: draft
stabilita: consolidata        # consolidata | provvisoria | bloccata
decisioni: [D-03, D-11, D-14]
questioni: [WQ-02, WQ-14, WQ-21, WQ-22]
dipende_da: [WF-00]
---
```

Un compilatore legge il front-matter di tutto il repository e produce L0.

**Costo**: circa dieci righe per documento, più uno script.

**Beneficio**: L0 non può mentire, e la manutenzione di L0 scende a zero.

Il front-matter permette inoltre interrogazioni che oggi richiedono lettura integrale: *quali documenti dipendono da D-07*, *cosa è bloccato su WQ-01*, *cosa è marcato provvisorio*.

---

# Sistema di indirizzamento

Identificatori stabili, mai riassegnati.

| Prefisso | Dominio |
|---|---|
| `D-nn` | decisioni architetturali |
| `WQ-nn` | questioni aperte del Workflow — **già adottato** |
| `P-nn` | principi |
| `TC-nn` | test case |
| `WF-nn` · `JS-nn` | documenti di sezione |

La differenza operativa è sostanziale: *"leggi la documentazione del Workflow"* costa migliaia di token; *"carica D-04, D-11, WQ-03"* ne costa poche centinaia e restituisce esattamente ciò che serve.

Gli identificatori sono l'unità di recupero. Senza di essi ogni domanda diventa una ricerca semantica, e ogni ricerca semantica restituisce approssimazioni.

---

# Protocollo di ingresso

Ciò che rende questo un componente e non una raccolta di file.

---

## All'apertura della sessione

1. caricare **L0** e nient'altro;
2. dichiarare l'area di lavoro;
3. richiedere le decisioni e le questioni aperte di quell'area;
4. **non proporre nulla prima del passo 3**.

---

## Durante il lavoro

Prima di proporre una modifica architetturale, verificarla contro l'elenco degli anti-pattern di L0.

Se la proposta vi compare, richiedere la decisione corrispondente **prima** di formularla.

---

## Alla chiusura di una decisione

Aggiungere una voce a L1, con alternative scartate e condizione di riapertura.

Aggiornare il front-matter dei documenti coinvolti.

Rigenerare L0.

---

## Perché il protocollo funziona

La manutenzione della documentazione è svolta dallo stesso agente che la consuma, come effetto collaterale del lavoro.

È l'unico modello di manutenzione che non dipende dalla disciplina di qualcuno che ricorda di aggiornare un file dopo aver finito.

---

# Verifica: il cold-start test

Un sistema di bootstrap non verificato è un'ipotesi.

**Procedura** — sessione nuova, caricato il solo L0, sottoporre domande a risposta nota.

Esempi:

- è ammessa la cancellazione di una credenza dalla Knowledge Base, e perché;
- perché la Priority non è memorizzata;
- cosa servirebbe per unire Workflow e JaSP in un unico modello;
- dove va collocata l'informazione *"il sistema è in produzione"*;
- quale decisione blocca oggi la progettazione del Planner.

**Interpretazione**

- risposta corretta → L0 è sufficiente su quel punto;
- risposta errata e sicura → **grave**: L0 induce in errore, non si limita a omettere;
- richiesta di chiarimento → comportamento corretto, l'informazione appartiene a L1.

**Funzione secondaria, altrettanto importante**: il test **limita la crescita di L0**.

Si aggiunge a L0 solo ciò che il test dimostra mancante. Senza questo criterio, L0 cresce fino a diventare il documento monolitico che il sistema doveva evitare.

---

# Alternative considerate

---

## Un unico file di contesto

**Scartata.**

Corto perde le motivazioni; lungo viene scorso anziché letto. In entrambi i casi è un secondo modello della verità, mantenuto a mano, che diverge dai documenti di sezione.

È la stessa ragione per cui JaSP non è mantenuto a mano.

---

## Nessun sistema: leggere la documentazione esistente

**Scartata.**

Risolve il recupero, non l'orientamento. Non dice cosa è congelato, non dice cosa è stato scartato, e costa l'intero repository in token.

---

## Ricerca semantica come unico meccanismo

**Scartata come meccanismo unico, mantenuta per il lavoro.**

La ricerca richiede di sapere cosa cercare. Al bootstrap è precisamente ciò che manca.

Nessuna query recupera un'alternativa scartata, perché non se ne conosce l'esistenza.

La ricerca è ottima a valle dell'orientamento e inutile a monte.

---

## Documentazione generata interamente dal codice

**Scartata.**

BlackAgent è in fase di progettazione: le decisioni precedono l'implementazione. Il codice non contiene le motivazioni e non contiene ciò che è stato respinto.

---

# Costo

| Attività | Costo | Frequenza |
|---|---|---|
| Front-matter sui documenti esistenti | ~1 ora | una volta |
| Ricostruzione retrospettiva del Decision Record | ~2–3 ore | una volta |
| Compilatore L0 | ~100 righe | una volta |
| Manutenzione per decisione | 1 voce + front-matter | ad ogni decisione |
| Cold-start test | 5 domande | ad ogni revisione maggiore |

Il costo dominante è la **ricostruzione retrospettiva**: le decisioni già prese vanno recuperate dalla cronologia della conversazione prima che diventi inaccessibile.

È l'unica attività di questo documento che ha una **scadenza**.

---

# Questioni aperte

---

## CB-01 — Granularità del Decision Record

Un file unico è comodo da leggere e cresce senza limite. Un file per area è più preciso e frammenta la lettura.

Non deciso.

---

## CB-02 — Chi esegue il compilatore

Uno script locale, un hook di commit, oppure l'assistente stesso su richiesta.

Dipende dagli strumenti effettivamente disponibili nel flusso di lavoro.

---

## CB-03 — Il payload di bootstrap è un'istanza del problema BlackAgent

L0 è una proiezione compressa di uno stato complesso, ottimizzata per il ragionamento di un LLM.

È strutturalmente il medesimo problema di JaSP, su un dominio diverso.

Se questa corrispondenza sia utilizzabile — riusando gli stessi principi di selezione della rilevanza — o se sia soltanto un'analogia, non è deciso.

---

## Stato del documento

Versione: 0.1 (Draft)

L'architettura a livelli, il criterio di triage e la generazione anziché manutenzione sono considerati stabili.

Formato del Decision Record e meccanismo di compilazione sono da definire.
