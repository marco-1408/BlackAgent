```
# Architecture Overview

L'architettura di BlackAgent definisce la struttura logica del framework.

L'obiettivo dell'architettura non è descrivere l'implementazione Python, ma definire i componenti, le loro responsabilità, le relazioni e il flusso delle informazioni.

L'architettura viene progettata seguendo un approccio Top-Down.

Prima vengono progettate le specifiche fondamentali del framework (JaSP, Workflow e Framework Response), successivamente vengono progettati i componenti che le utilizzano (Agent, Planner, Executor, JaSP Formatter e LLM).

Ogni componente deve avere una singola responsabilità, comunicare esclusivamente tramite strutture dati definite e rispettare i principi descritti nel Manifesto JaSP.
```

---