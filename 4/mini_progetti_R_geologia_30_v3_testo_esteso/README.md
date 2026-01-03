# 30 mini-progetti in R (solo Base R) per Geologia – Primo anno

Questa cartella contiene **30 notebook didattici** (in formato **R Markdown** `.Rmd`) pensati come *mini‑progetti modello*.
Ogni notebook è strutturato così:

1. **Inquadramento del problema (geologico / geoscientifico)**
2. **Descrizione del dataset**
3. **Analisi passo‑passo** con codice **Base R** (senza `dplyr`)
4. **Conclusioni + possibili estensioni / esercizi**

## Come usare il materiale

1. Apri la cartella in **RStudio** (consigliato).
2. Apri un file `.Rmd` nella cartella `notebooks/`.
3. Esegui i chunk dall’alto verso il basso.

> I dataset sono già presenti in `data/` per lavorare **offline**.  
> In ogni notebook è comunque presente anche l’URL pubblico per riscaricare i dati se serve.

## Nota su internet
- Se il file in `data/` esiste, il notebook lo usa **in locale**.
- Se manca, il notebook prova a scaricarlo con `download.file()`.

## Dataset inclusi
- Dataset sintetici geoscientifici (subsurface / geostatistica) dal repository **GeoDataSets** di Michael J. Pyrcz (GeostatsGuy).
- Dataset “Volcanic eruptions” e dataset chimici (elementi / energie di ionizzazione) dal sito **scipython.com** (Christian Hill).

Per i dettagli e le citazioni complete, vedi l’introduzione di ciascun notebook.

Buon lavoro!

## Versione “testo esteso”

In questa versione i notebook contengono **molto più testo** (glossario, errori comuni, spiegazione dei chunk, appendice sulle funzioni R e un paragrafo‑modello per la relazione), così possono essere letti quasi come piccoli capitoli di un libro.

