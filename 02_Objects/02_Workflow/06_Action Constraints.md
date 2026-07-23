# Action Constraints

---

## Stato

🔄 **Draft**

Versione: **0.1**

Strato: **Impegnato**

Origine: scissione del Constraint Set della V0 (modifica M2)

---

# Definizione

## Scopo

Rappresentare i vincoli che limitano ciò che il framework **può fare nel mondo**.

Un Action Constraint è verificato **prima** di agire.

Un Action Constraint **non esprime preferenze**: esprime impossibilità.

---

## Domanda Architetturale

> Cosa il framework non può fare?

---

## Input

Commitment del Planner su credenze della [[03_Knowledge Base]].

---

## Output

Sezione **Constraints** del protocollo JaSP.

Interrogata dal Planner prima di ogni decisione e dall'Executor prima di ogni azione.

---

# Responsabilità

Gli Action Constraints sono responsabili esclusivamente della rappresentazione dei limiti dell'azione.

Non sono responsabili di:

- dedurre o generare nuovi vincoli, che emergono come credenze nella [[03_Knowledge Base]];
- rappresentare preferenze, che appartengono a [[05_Decision Criteria]];
- vincolare la forma della risposta, che appartiene a [[07_Output Constraints]];
- **verificare** il rispetto dei vincoli, che è responsabilità dei componenti che agiscono.

Questa sezione rappresenta i vincoli. Non li applica.

---

# Motivazione progettuale

## Perché separati dalla Knowledge Base

Un vincolo poggia su una credenza, e si potrebbe sostenere che sia una vista sulla Knowledge Base.

La ragione della separazione è il **Principio della Divergenza dei Fallimenti**:

- credere una cosa falsa è uno stato epistemico correggibile;
- violare un vincolo è un **danno**, spesso irreversibile e sempre esterno al framework.

Le due categorie richiedono inoltre modalità di accesso opposte: la Knowledge Base viene esplorata, gli Action Constraints vengono interrogati integralmente prima di ogni singola azione.

## Perché separati dagli Output Constraints

Il crash test sul **Test Case 01** ha mostrato che il Constraint Set della V0 conteneva due specie incompatibili:

| Vincolo | Verificato da | Quando |
|---|---|---|
| *Do not modify original evidence* | Planner · Executor | **prima** di agire |
| *No Internet access* | Planner · Executor | prima di agire |
| *Every conclusion must be supported by evidence* | proiezione in Required Output | **dopo**, sulla risposta |
| *Every hypothesis must specify its confidence level* | proiezione in Required Output | dopo, sulla risposta |

Consumatore diverso, momento di valutazione diverso, modo di fallire diverso.

Quattro vincoli su sei del caso appartenevano alla seconda specie: non era un caso limite, era la maggioranza.

## Perché additivi e non sostitutivi

Un vincolo rilassato silenziosamente è **indistinguibile** da un vincolo dimenticato.

In un dominio in cui la violazione produce danni reali, questa indistinguibilità è inaccettabile. Il rilassamento deve quindi essere un atto esplicito e motivato, non l'effetto collaterale di un aggiornamento.

---

# Politica di mutazione

**Revisionabile prevalentemente additiva.**

## Operazioni ammesse

- aggiunta di un nuovo vincolo;
- inasprimento di un vincolo esistente;
- rilassamento esplicito, con motivazione registrata.

## Operazioni vietate

- rimozione silenziosa;
- rilassamento privo di atto esplicito;
- impegno privo di commitment link.

---

# Relazioni

## Con la Knowledge Base

Ogni vincolo referenzia la credenza che lo giustifica.

Vale per i vincoli dichiarati dall'utente — *"l'utente ha dichiarato di non modificare le evidenze"* — quanto per quelli scoperti durante l'esecuzione.

La differenza tra le due origini è epistemicamente rilevante e apre la questione 2.

## Con il Plan

Gli Action Constraints filtrano lo spazio delle opzioni prima che i [[05_Decision Criteria]] lo ordinino.

L'ordine è significativo: si scarta l'inammissibile, poi si preferisce tra ciò che resta.

## Con l'Executor

L'Executor interroga questa sezione prima di ogni azione.

È l'unica sezione del Workflow che l'Executor consulta.

## Con la provenienza `caused`

Il vincolo *"every action must be reversible when possible"* del **Test Case 03** interagisce direttamente con la provenienza `caused` della [[03_Knowledge Base]].

L'obbligo di ripristino non è persistito da nessuna parte: è **derivato** applicando questo vincolo alle credenze `caused` ancora vere.

È un esempio concreto di come la disciplina primitivo/derivato eviti una sezione dedicata agli effetti collaterali.

## Con JaSP

Alimenta integralmente la sezione **Constraints**.

---

# Principi architetturali applicabili

---

## Principio della Sicurezza

Ogni decisione del framework deve rispettare tutti i vincoli di azione noti.

---

## Principio della Coerenza

Nessuna decisione può violare un vincolo già noto.

---

## Principio della Divergenza dei Fallimenti

Un vincolo violato produce un danno.

Questo lo separa sia dalle credenze sia dalle preferenze.

---

## Principio dell'Additività

Un vincolo può uscire dall'insieme solo tramite un atto esplicito.

---

## Principio della Commitment Esplicita

Ogni vincolo referenzia la credenza che lo giustifica.

---

# Questioni aperte

---

## 1. Vincoli condizionali

Il **Test Case 03** dichiara *operate only on the local machine*.

Il vincolo potrebbe valere solo durante la fase di contenimento e decadere in fase di analisi.

Se l'ambito di validità debba essere rappresentato, derivato dallo stato del [[08_Plan]], o escluso dalla V1, non è deciso.

La questione è simmetrica alla questione 3 di [[05_Decision Criteria]].

---

## 2. Asimmetria tra vincoli scoperti e vincoli di sicurezza

Un vincolo scoperto — *"il sistema è in produzione"* — poggia su una credenza con confidenza inferiore a 1.

Per il **Principio della Commitment Esplicita**, il crollo di quella credenza dovrebbe marcare il vincolo come da rivedere.

Ma un vincolo di sicurezza che decade automaticamente al calare della confidenza è **pericoloso**: l'incertezza dovrebbe rendere il framework più prudente, non meno.

Esiste quindi un'asimmetria tra lo strato epistemico e i vincoli di sicurezza che il Principio della Commitment Esplicita, così come formulato, non cattura.

**È la questione aperta più importante di questa sezione**, e potrebbe richiedere una qualificazione del principio in [[00_Workflow Overview]].

---

## 3. Chi verifica il rispetto

Questa sezione rappresenta i vincoli ma non li applica.

Non è deciso se la verifica competa al Planner, all'Executor, al Workflow Validator, o a un componente dedicato.

La decisione è fuori dal perimetro del Workflow, ma la sezione deve essere progettata in modo da renderla interrogabile in modo efficiente e completo.

---

## 4. Vincoli impliciti nel dominio

Alcuni vincoli non vengono mai dichiarati perché ovvi al professionista — *non distruggere le evidenze volatili prima di averle acquisite*.

Se debbano essere generati dalla Knowledge Infrastructure prevista nella roadmap, o restare a carico dell'utente, è fuori dal perimetro della V1 ma va registrato.

---

## Stato della sezione

Versione: 0.1 (Draft)

Scopo, separazione dagli Output Constraints e politica additiva sono considerati stabili.

Il rapporto tra confidenza della credenza e forza del vincolo è irrisolto e va affrontato prima della progettazione dei campi.
