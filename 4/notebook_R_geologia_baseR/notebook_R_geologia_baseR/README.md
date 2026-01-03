# Notebook didattici: R base per Geologia (senza dplyr)

Questa cartella contiene:
- `notebooks/` : 20 notebook RMarkdown (`.Rmd`) numerati 01–20
- `data/` : dataset `.csv` da leggere in locale

## Come usare (consigliato)
1. Apri il file `notebook_R_geologia_baseR.Rproj` con RStudio
2. Apri un notebook in `notebooks/`
3. Esegui i chunk con **Run** oppure genera l'HTML con **Knit**

## Percorsi ai dati
Nei notebook i dati sono letti con percorsi relativi, ad esempio:
`read.csv("../data/campioni_roccia.csv")`

Funziona perché:
- i notebook stanno in `notebooks/`
- i dati stanno in `data/`

## Requisiti
- R (consigliato >= 4.0)
- RStudio (opzionale ma comodo)
- per Knit: pacchetto `rmarkdown`
  install.packages("rmarkdown")
