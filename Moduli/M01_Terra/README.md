# M01 · Terra

## Introduzione a R e all’analisi dei dati

Dai primi oggetti in R alla lettura critica di una tabella di misure.

[Presentazione PDF](R_analisi_dati_completa.pdf) · [Modulo completo · ZIP](Terra_M01_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

I pacchetti richiesti compaiono accanto allo ZIP. In R Lab usa **Pacchetti → Ripristina pacchetti progetto** prima di eseguire il codice. [Istruzioni anche per RStudio](../../GUIDA.md#pacchetti-per-capitolo).

Comincia dal capitolo **00**. Nel primo blocco attivo controlla che `2 + 3` restituisca `[1] 5`. Salta i blocchi con `eval=FALSE`, che illustrano anche errori intenzionali.

| Capitolo | Argomento | Lettura | R Lab e RStudio |
|:--|:--|:--:|:--:|
| 00 | Il primo incontro con R | [HTML](HTML/Terra_M01_00.html?raw=true) | [ZIP](Notebook/Terra_M01_00.zip?raw=true) |
| 00a | Oggetti, vettori e funzioni | [HTML](HTML/Terra_M01_00a.html?raw=true) | [ZIP](Notebook/Terra_M01_00a.zip?raw=true) |
| 00b | Condizioni, selezioni e tabelle | [HTML](HTML/Terra_M01_00b.html?raw=true) | [ZIP](Notebook/Terra_M01_00b.zip?raw=true) |
| 00c | File, sessione ed errori | [HTML](HTML/Terra_M01_00c.html?raw=true) | [ZIP](Notebook/Terra_M01_00c.zip?raw=true) |
| 01 | Dalla misura alla tabella | [HTML](HTML/Terra_M01_01.html?raw=true) | [ZIP](Notebook/Terra_M01_01.zip?raw=true) |
| 02 | Importare e controllare una tabella | [HTML](HTML/Terra_M01_02.html?raw=true) | [ZIP](Notebook/Terra_M01_02.zip?raw=true) |
| 02b | Lettura e controllo dei file Excel | [HTML](HTML/Terra_M01_02b.html?raw=true) | [ZIP](Notebook/Terra_M01_02b.zip?raw=true) · `readxl` |
| 02c | Funzioni, cicli e liste | [HTML](HTML/Terra_M01_02c.html?raw=true) | [ZIP](Notebook/Terra_M01_02c.zip?raw=true) |
| 03 | Terra01: medie dei prelievi e delle stazioni | [HTML](HTML/Terra_M01_03.html?raw=true) | [ZIP](Notebook/Terra_M01_03.zip?raw=true) |
| 04 | La distribuzione della pioggia | [HTML](HTML/Terra_M01_04.html?raw=true) | [ZIP](Notebook/Terra_M01_04.zip?raw=true) |
| 05 | Campionamento e rappresentatività dei siti | [HTML](HTML/Terra_M01_05.html?raw=true) | [ZIP](Notebook/Terra_M01_05.zip?raw=true) |
| 06 | Variabilità delle medie e ripetizione del campionamento | [HTML](HTML/Terra_M01_06.html?raw=true) | [ZIP](Notebook/Terra_M01_06.zip?raw=true) |
| 07 | Correlazione tra misure meteorologiche | [HTML](HTML/Terra_M01_07.html?raw=true) | [ZIP](Notebook/Terra_M01_07.zip?raw=true) |
| 08 | Retta di regressione, residui e intervalli | [HTML](HTML/Terra_M01_08.html?raw=true) | [ZIP](Notebook/Terra_M01_08.zip?raw=true) |
| 09 | Calendario, copertura e confronti stagionali | [HTML](HTML/Terra_M01_09.html?raw=true) | [ZIP](Notebook/Terra_M01_09.zip?raw=true) |
| 10 | Media mobile e verifica delle previsioni | [HTML](HTML/Terra_M01_10.html?raw=true) | [ZIP](Notebook/Terra_M01_10.zip?raw=true) |
| 11 | Analisi di un registro di campionamento | [HTML](HTML/Terra_M01_11.html?raw=true) | [ZIP](Notebook/Terra_M01_11.zip?raw=true) · `readxl` |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [00](Notebook/Terra_M01_00.zip?raw=true) e [00a](Notebook/Terra_M01_00a.zip?raw=true) in formato ZIP. Nella console crea il vettore delle temperature con 12, 14 e 16. Aggiungi 18 come quarta misura e verifica che la nuova media sia 15.

**Per la discussione** · Se aggiungi una misura, quali istruzioni devi rieseguire per aggiornare la media?

Ritrovi il registro meteorologico dei capitoli 04 e 09 nell’[esempio guidato sulla pioggia](../../Progetto/). Prova a cambiare la definizione di giorno piovoso e spiega che cosa accade al confronto fra anni.

### Esplora con Lab Geo

Apri la [lezione di Terra](https://marzione00.github.io/Lab_Geo/#lezione-M01) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Definire la quantità di interesse](https://marzione00.github.io/Lab_Geo/#laboratorio/m01-estimando)
- [Confrontare campagne ripetute](https://marzione00.github.io/Lab_Geo/#laboratorio/m01-confronto-disegni)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Terra_M01/00_Inizia_qui.html`**.
3. Per eseguire il codice in RStudio apri `Scienze_della_Terra.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Le pagine in `lettura_html/` contengono il testo e il codice dei 17 capitoli. Inizia da 00 se non hai mai usato R. Per leggere i file Excel nei capitoli 02b e 11 serve `readxl`. Nel pacchetto trovi anche un glossario e le note per il docente.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[Indice del corso](../../) · [M02 · Tellus →](../M02_Tellus/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
