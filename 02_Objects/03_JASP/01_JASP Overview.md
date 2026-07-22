# JaSP Overview

JaSP (Jangs Agent Semantic Protocol) è il protocollo di comunicazione tra il Workflow e il modello LLM.

Lo scopo di JaSP è rappresentare il problema in una forma strutturata, semanticamente coerente e ottimizzata per il ragionamento del modello.

JaSP non descrive la richiesta dell'utente.

Descrive esclusivamente lo stato operativo del problema nel momento corrente.

Il protocollo viene progettato prima del Workflow.

Successivamente il Workflow verrà costruito affinché possa fornire tutte le informazioni richieste da JaSP.

Ogni sezione del protocollo risponde ad una specifica domanda cognitiva che il modello deve poter risolvere prima di iniziare il ragionamento.

JaSP rappresenta il principale punto di comunicazione tra il framework e il modello ed è uno degli elementi fondamentali dell'architettura di BlackAgent.