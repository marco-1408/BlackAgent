# Decision Criteria

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Introdotta in: **V1** (modifica M1)

---

# Definizione

## Scopo

Rappresentare gli ordinamenti di preferenza che il framework applica quando deve scegliere tra alternative **tutte ammissibili**.

Un Decision Criterion non vieta nulla.

Un Decision Criterion non definisce obiettivi.

Rappresenta esclusivamente ciò che il framework preferisce, a parità di ammissibilità.

---

## Domanda Architetturale

> A parità di ammissibilità, cosa preferisce il framework?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]].

---

## Output

- Input della funzione di **Priority**, che resta derivata
- Futura sezione **Decision Context** del protocollo JaSP

---

# Responsabilità

I Decision Criteria sono responsabili esclusivamente della rappresentazione delle preferenze.

Non sono responsabili di:

- vietare azioni, che è responsabilità di [[06_Action Constraints]];
- definire obiettivi, che è responsabilità di [[08_Plan]];
- calcolare la Priority, che è derivata e responsabilità del Planner;
- risolvere i conflitti tra preferenze concorrenti.

---

# Motivazione progettuale

## L'evidenza

Il **Test Case 03 — Incident Response** produce sette elementi trattati come vincoli. Tre di essi non vietano nulla:

```
Prioritize containment over investigation
Prefer low-risk containment actions first
Minimize response time
```

Non sono Constraint, perché non proibiscono.

Non sono Goal, perché non sono stati di conoscenza da raggiungere.

Non sono credenze, perché non descrivono il mondo.

Nella V0 questi elementi erano letteralmente privi di collocazione.

## La distinzione operativa

| | Enunciato | Fallimento |
|---|---|---|
| **Action Constraint** | *non puoi fare X* | danno |
| **Decision Criterion** | *tra A e B, preferisci A* | piano subottimo ma valido |

È un'applicazione diretta del **Principio della Divergenza dei Fallimenti**: le due categorie non falliscono nello stesso modo e non possono condividere contenitore.

## Il motivo architetturale decisivo

La V0 aveva rimosso la **Priority** dal Plan perché derivata, applicando correttamente il Principio Primitivo/Derivato.

Ma la funzione di valutazione della Priority prende in input esattamente questi criteri.

Senza una casa per gli input, la Priority **non era derivabile dal Workflow**: la V0 aveva eliminato un campo derivato lasciando i suoi ingredienti fuori dal modello, risultando internamente incoerente rispetto alla propria regola.

I Decision Criteria non sono una sezione aggiunta per completezza. Sono la riparazione di quell'incoerenza.

## Precedente già rilevato nel progetto

La valutazione originale del Test Case 03 aveva già intercettato il fenomeno **lato JaSP**, formulandolo come:

> Constraint = *"non puoi fare X"*
> Decision Context = *"tra A e B, preferisci A perché il tempo è critico"*

Il crash test mostra che l'origine del problema non è nel protocollo ma **a monte, nel modello dati**.

---

# Politica di mutazione

**Revisionabile additiva**, prevalentemente stabile.

## Operazioni ammesse

- aggiunta di un nuovo criterio;
- revisione di un criterio esistente;
- ritiro esplicito, con motivazione.

## Operazioni vietate

- rimozione silenziosa;
- impegno privo di commitment link.

## Sulla stabilità

I Decision Criteria nascono quasi interamente al bootstrap, poiché derivano dall'urgenza, dalle priorità e dai trade-off impliciti nella richiesta dell'utente.

Evolvono raramente, ma possono farlo: un incidente che si rivela più grave del previsto può introdurre una preferenza per il contenimento che inizialmente non esisteva.

---

# Relazioni

## Con la Knowledge Base

Ogni criterio referenzia la credenza che lo giustifica.

Vale anche per i criteri dichiarati esplicitamente dall'utente: la dichiarazione diventa prima una credenza con provenienza `request`, poi un impegno.

## Con il Plan

I Decision Criteria sono consumati insieme al [[08_Plan]] e alla [[03_Knowledge Base]] per derivare la **Priority** dei Goal e selezionare il Current Goal.

È la relazione più importante di questa sezione: senza di essa la selezione del Current Goal sarebbe arbitraria o cablata.

## Con gli Action Constraints

Sezione **gemella per origine** — spesso i due insiemi nascono dalla stessa frase dell'utente — ma **distinta per fallimento**.

Il confine operativo è ancora da rendere preciso: vedi questione aperta 4.

## Con JaSP

**Nessuna sezione dell'attuale protocollo.**

Questo rende i Decision Criteria l'unica sezione del Workflow attualmente non proiettata.

Non viola il **Principio dello Scheletro Fisso**: la sezione non esiste per un fabbisogno di dominio, ma per un fabbisogno del framework — la derivabilità della Priority. Il suo consumatore attuale è il Planner, non il modello.

Alimenterà la futura sezione **Decision Context** già prevista nella roadmap di JaSP.

---

# Principi architetturali applicabili

---

## Principio della Divergenza dei Fallimenti

Un criterio ignorato produce un piano subottimo ma valido.

Un vincolo violato produce un danno.

Le due categorie appartengono a sezioni diverse.

---

## Principio Primitivo/Derivato

Questa sezione esiste affinché la Priority possa restare derivata.

Ogni input di una derivazione deve avere una casa primitiva nel Workflow.

---

## Principio della Commitment Esplicita

Ogni criterio referenzia la credenza che lo giustifica.

---

## Principio della Minimalità

Devono essere rappresentati esclusivamente i criteri che modificano effettivamente una scelta.

Un criterio che non discrimina tra alternative non appartiene a questa sezione.

---

# Questioni aperte

---

## 1. Struttura dell'ordinamento

Il **Test Case 03** produce un **ordinamento parziale**: alcune coppie sono confrontabili, altre no.

Non è deciso se serva un ordinamento totale, un ordinamento parziale, o un sistema pesato.

L'ordinamento parziale è probabilmente sufficiente e certamente più onesto, ma richiede una politica per le coppie non confrontabili.

---

## 2. Criteri in conflitto

Nel **Test Case 03**, *minimize response time* e *prefer low-risk actions first* possono entrare in conflitto diretto: l'azione più rapida è spesso la più invasiva.

Non è deciso se il conflitto vada risolto nel Workflow — tramite un meta-ordinamento — oppure delegato alla funzione di Priority, oppure esposto al modello perché lo risolva contestualmente.

**È la questione aperta più significativa di questa sezione.**

---

## 3. Ambito di validità

Un criterio può valere solo in una fase della sessione.

*Prioritize containment over investigation* è ragionevole durante l'emergenza e diventa controproducente una volta ottenuto il contenimento.

Se l'ambito debba essere rappresentato esplicitamente, derivato dallo stato del Plan, o ignorato in V1, non è deciso.

---

## 4. Confine con gli Action Constraints

Il **Test Case 04** dichiara dodici ore a disposizione.

Una scadenza rigida è un [[06_Action Constraints|Action Constraint]]. Una tendenza a minimizzare il tempo è un Decision Criterion.

La stessa frase dell'utente può produrre entrambi, e il criterio di smistamento non è ancora operativo.

Regola provvisoria: se il superamento produce un **fallimento**, è un vincolo; se produce un **risultato peggiore**, è un criterio.

---

## Stato della sezione

Versione: 0.1 (Draft)

Esistenza, scopo e motivazione architetturale sono considerati stabili.

La struttura dell'ordinamento e la gestione dei conflitti sono interamente da progettare.
