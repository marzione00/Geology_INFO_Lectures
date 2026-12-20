# M08 · Polychroma

## Analisi multivariata dei campioni

Distingui i campioni geologici con più variabili. Esplora la geometria della PCA e verifica quanto i gruppi dipendano dalle scelte di scala e di distanza.

[Presentazione PDF](Polychroma_M08_multivariata.pdf) · [Modulo completo · ZIP](Polychroma_M08_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Otto misure per confrontare le rocce | 3–14 | N01–N02 | [HTML](HTML/Polychroma_M08_01.html?raw=true) | [ZIP](Notebook/Polychroma_M08_01.zip?raw=true) |
| 02 | Quanta variabilità entra nel piano? | 27–39, 45–47 | N03–N04 | [HTML](HTML/Polychroma_M08_02.html?raw=true) | [ZIP](Notebook/Polychroma_M08_02.zip?raw=true) |
| 03 | Dove si colloca il campione R001? | 37–42, 47–52 | N05–N06 | [HTML](HTML/Polychroma_M08_03.html?raw=true) | [ZIP](Notebook/Polychroma_M08_03.zip?raw=true) |
| 04 | Ricostruzione e vincoli geometrici | 18–19, 53–56 | N07–N08 | [HTML](HTML/Polychroma_M08_04.html?raw=true) | [ZIP](Notebook/Polychroma_M08_04.zip?raw=true) |
| 05 | Parti di un totale e distanze fra rocce | 8–9, 20–26 | N09–N10 | [HTML](HTML/Polychroma_M08_05.html?raw=true) | [ZIP](Notebook/Polychroma_M08_05.zip?raw=true) |
| 06 | Il campione più incerto del gruppo | 58–67, 76–79 | N11–N12 | [HTML](HTML/Polychroma_M08_06.html?raw=true) | [ZIP](Notebook/Polychroma_M08_06.zip?raw=true) |
| 07 | Scegliere i gruppi e rappresentarli | 69–70, 73–82 | N13–N14 | [HTML](HTML/Polychroma_M08_07.html?raw=true) | [ZIP](Notebook/Polychroma_M08_07.zip?raw=true) |
| 08 | Dai profili dei gruppi alle fusioni di Ward | 68, 83–93, 101 | N15–N16 | [HTML](HTML/Polychroma_M08_08.html?raw=true) | [ZIP](Notebook/Polychroma_M08_08.zip?raw=true) |
| 09 | Stabilità delle assegnazioni e casi da verificare | 71–72, 91–100 | N17–N18 | [HTML](HTML/Polychroma_M08_09.html?raw=true) | [ZIP](Notebook/Polychroma_M08_09.zip?raw=true) |
| 10 | Quattro gruppi e due percorsi verso la PCA | 73–82, 104–108 | N19–N20 | [HTML](HTML/Polychroma_M08_10.html?raw=true) | [ZIP](Notebook/Polychroma_M08_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [02](Notebook/Polychroma_M08_02.zip?raw=true) e [07](Notebook/Polychroma_M08_07.zip?raw=true) in formato ZIP. Colora il grafico delle prime due componenti in base ai gruppi stimati sulle otto variabili. Indica quanta variabilità resta fuori dal piano.

**Per la discussione** · Due rocce vicine nel piano delle prime due componenti sono vicine anche nello spazio completo?

### Esplora con Lab Geo

Apri la [lezione di Polychroma](https://marzione00.github.io/Lab_Geo/#lezione-M08) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Scale e distanze multivariate](https://marzione00.github.io/Lab_Geo/#laboratorio/m08-standardizzazione)
- [Sensibilità di una partizione](https://marzione00.github.io/Lab_Geo/#laboratorio/m08-robustezza)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Polychroma_M08/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Polychroma_M08.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i calcoli bastano i pacchetti distribuiti con R.

Il laboratorio **Componenti principali** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Polychroma_M08.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M07 · Aurora](../M07_Aurora/) · [Indice del corso](../../) · [M09 · Borealis →](../M09_Borealis/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
