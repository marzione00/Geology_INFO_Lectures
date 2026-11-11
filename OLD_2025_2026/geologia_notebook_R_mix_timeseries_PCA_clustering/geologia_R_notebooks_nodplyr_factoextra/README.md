# Notebooks R (R Markdown) – versione senza dplyr/tidyr (solo base R + ggplot2)

Questa versione evita `dplyr`, `tidyr`, `readr`, `lubridate` e simili.

Pacchetti usati:
- `ggplot2`
- `forecast` (STL/MSTL)
- `FactoMineR` (PCA)
- `factoextra` (grafici PCA in stile ggplot)

## Struttura
- `data/`      -> i 20 CSV
- `notebooks/` -> 20 file `.Rmd`, uno per dataset

## Come eseguire in RStudio
1. Scompatta lo zip.
2. Imposta come Working Directory la cartella `geologia_R_notebooks_nodplyr_factoextra/`.
3. Apri un `.Rmd` da `notebooks/`.
4. Installa i pacchetti (una sola volta):

```r
install.packages(c("ggplot2","forecast","FactoMineR","factoextra"))
```

5. Premi **Knit** oppure esegui i chunk.

## Nota su verifica
In questo ambiente non e' disponibile R per eseguire i notebook automaticamente.
Ho quindi fatto un controllo *statico* su:
- esistenza colonne tempo/target nei CSV
- assenza di `dplyr/tidyr/readr/lubridate/tidyverse` nei notebook


## Verifica automatica sul tuo PC
Dopo aver installato i pacchetti, puoi renderizzare *tutti* i notebook con:

```r
Rscript render_all.R
```

Gli output finiscono nella cartella `rendered/`.


## Novità: notebook solo PCA + clustering (non time-series)

Ho aggiunto notebook dedicati ad analisi **multivariata pura** (PCA + clustering), utili quando i dati sono:
- cross-sectional (campioni indipendenti) oppure
- multi-sito (clusterizzare siti invece di fare serie temporali)

Nuovi file:
- `data/dataset_21_fossili_morfometria.csv` + `notebooks/dataset_21_fossili_morfometria_PCA_clustering.Rmd`
- `data/dataset_22_geochimica_ossidi_magmatici.csv` + `notebooks/dataset_22_ossidi_magmatici_PCA_clustering.Rmd`
- `data/dataset_23_microfossili_abbondanze.csv` + `notebooks/dataset_23_microfossili_PCA_clustering_CLR.Rmd`
- Variante clustering per dataset 13: `notebooks/dataset_13_geochimica_suolo_PCA_clustering_siti.Rmd`

