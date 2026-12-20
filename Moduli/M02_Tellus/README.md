# M02 · Tellus

## R e gestione dei dati

Dal registro di campagna a una tabella analitica verificabile.

[Presentazione PDF](Tellus_M02_gestione_dati.pdf) · [Modulo completo · ZIP](Tellus_M02_R_commentato.zip?raw=true) · [Quaderno degli esercizi](Tellus_M02_quaderno_esercizi.pdf) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

Nei capitoli 01, 03 e 05 il pacchetto `readxl` è facoltativo per il confronto con Excel. Il percorso sui CSV funziona anche senza.

| Capitolo | Argomento | Lettura | R Lab e RStudio |
|:--|:--|:--:|:--:|
| 01 | Struttura e verifica del registro di campionamento | [HTML](HTML/Tellus_M02_01.html?raw=true) | [ZIP](Notebook/Tellus_M02_01.zip?raw=true) |
| 02 | Criteri di inclusione e selezione delle osservazioni | [HTML](HTML/Tellus_M02_02.html?raw=true) | [ZIP](Notebook/Tellus_M02_02.zip?raw=true) |
| 03 | Importazione e conversione delle misure morfometriche | [HTML](HTML/Tellus_M02_03.html?raw=true) | [ZIP](Notebook/Tellus_M02_03.zip?raw=true) |
| 04 | Densità delle rocce e ponderazione delle medie | [HTML](HTML/Tellus_M02_04.html?raw=true) | [ZIP](Notebook/Tellus_M02_04.zip?raw=true) |
| 05 | Collegamento tra tabelle e peso delle osservazioni | [HTML](HTML/Tellus_M02_05.html?raw=true) | [ZIP](Notebook/Tellus_M02_05.zip?raw=true) |
| 06 | Dati mancanti, censura e stima della media | [HTML](HTML/Tellus_M02_06.html?raw=true) | [ZIP](Notebook/Tellus_M02_06.zip?raw=true) |
| 07 | Coerenza geometrica e stima dello spessore radiale | [HTML](HTML/Tellus_M02_07.html?raw=true) | [ZIP](Notebook/Tellus_M02_07.zip?raw=true) |
| 08 | Chiusura e normalizzazione dei dati composizionali | [HTML](HTML/Tellus_M02_08.html?raw=true) | [ZIP](Notebook/Tellus_M02_08.zip?raw=true) |
| 09 | Funzioni in R e validità degli argomenti | [HTML](HTML/Tellus_M02_09.html?raw=true) | [ZIP](Notebook/Tellus_M02_09.zip?raw=true) |
| 10 | Costruzione e verifica della tabella analitica | [HTML](HTML/Tellus_M02_10.html?raw=true) | [ZIP](Notebook/Tellus_M02_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [01](Notebook/Tellus_M02_01.zip?raw=true) e [05](Notebook/Tellus_M02_05.zip?raw=true) in formato ZIP. Conta le righe e i prelievi distinti prima e dopo il collegamento. Ripeti il controllo con la stazione C duplicata.

**Per la discussione** · Come può cambiare la concentrazione media dopo aver aggiunto solo le quote delle stazioni?

### Esplora con Lab Geo

Apri la [lezione di Tellus](https://marzione00.github.io/Lab_Geo/#lezione-M02) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Oggetti espliciti e stato dell’analisi](https://marzione00.github.io/Lab_Geo/#laboratorio/m02-progetto)
- [Verificare una tabella analitica](https://marzione00.github.io/Lab_Geo/#laboratorio/m02-tabella)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Tellus_M02/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Tellus_M02.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Ogni capitolo propone una verifica sui dati in R e una prova facoltativa in Excel. Puoi aprire il volume commentato, esplorare il laboratorio su istogrammi e boxplot oppure importare in R Lab lo ZIP del singolo capitolo.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M01 · Terra](../M01_Terra/) · [Indice del corso](../../) · [M03 · Iride →](../M03_Iride/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
