# Notebook didattici in R – Versione con ggplot2 + (factoextra) per grafici avanzati

Questa versione mantiene una struttura “stile libro di testo”:
- apertura di ogni notebook con presentazione (obiettivi, cosa si impara)
- introduzione prima di ogni chunk (scopo + output atteso + interpretazione)
- codice senza dplyr (Base R per manipolazione; ggplot2 per grafici)

Pacchetti usati:
- readxl (Excel)
- ggplot2 (grafici)
- factoextra + ggrepel (solo nei notebook PCA/Clustering; grafici fviz separati e senza etichette sovrapposte)

## File
- dati morfometrici fossili.xlsx
- traverse_microsonda.xlsx
- analisi_dataset.xlsx (opzionale)

## Notebook inclusi
00–04: introduzione e analisi di base  
05–10: tecniche avanzate (apply, PCA, clustering, bootstrap, modellazione, trend/smoothing)

## Nota importante (errore “plot.new has not been called yet”)
In Base R, funzioni come `lines()` richiedono un grafico già aperto. In questa versione i trend sono mostrati con ggplot2
(o con plot completo nello stesso chunk), così il notebook non dipende dall’ordine di esecuzione dei chunk.
