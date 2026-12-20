# M05 · Pelago

## Campionamento, stima e incertezza

Quanto cambierebbe la stima con un altro campione? Confronta disegni di campionamento, intervalli di confidenza e ricampionamenti bootstrap.

[Presentazione PDF](Pelago_M05_campionamento_stima.pdf) · [Modulo completo · ZIP](Pelago_M05_R_commentato.zip?raw=true) · [Quaderno degli esercizi](Pelago_M05_quaderno_esercizi.pdf) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Dalla popolazione alla media cumulativa | 3–7, 12, 25–26, 31–32 | N01–N02 | [HTML](HTML/Pelago_M05_01.html?raw=true) | [ZIP](Notebook/Pelago_M05_01.zip?raw=true) |
| 02 | La precisione delle medie e il ruolo delle stazioni | 24–26, 30–35, 38–41 | N03–N04 | [HTML](HTML/Pelago_M05_02.html?raw=true) | [ZIP](Notebook/Pelago_M05_02.zip?raw=true) |
| 03 | Dal diametro individuale all’intervallo di Student | 36–37, 42, 47–51, 58 | N05–N06 | [HTML](HTML/Pelago_M05_03.html?raw=true) | [ZIP](Notebook/Pelago_M05_03.zip?raw=true) |
| 04 | Copertura e selezione dei provini | 16–20, 23, 44, 52–53 | N07–N08 | [HTML](HTML/Pelago_M05_04.html?raw=true) | [ZIP](Notebook/Pelago_M05_04.zip?raw=true) |
| 05 | Il peso delle stazioni e dei valori ripetuti | 7–10, 13, 45–46, 60–61 | N09–N10 | [HTML](HTML/Pelago_M05_05.html?raw=true) | [ZIP](Notebook/Pelago_M05_05.zip?raw=true) |
| 06 | Una replica bootstrap vista dagli indici | 60–63, 65–69, 71 | N11–N12 | [HTML](HTML/Pelago_M05_06.html?raw=true) | [ZIP](Notebook/Pelago_M05_06.zip?raw=true) |
| 07 | Quote casuali e pesi fissati nel bootstrap | 72–75, 106 | N13–N14 | [HTML](HTML/Pelago_M05_07.html?raw=true) | [ZIP](Notebook/Pelago_M05_07.zip?raw=true) |
| 08 | Gruppi indipendenti, coppie e stazioni | 55–57, 72, 76–81, 85 | N15–N16 | [HTML](HTML/Pelago_M05_08.html?raw=true) | [ZIP](Notebook/Pelago_M05_08.zip?raw=true) |
| 09 | Differenze fra affioramenti e precisione numerica | 82–85, 96–102 | N17–N18 | [HTML](HTML/Pelago_M05_09.html?raw=true) | [ZIP](Notebook/Pelago_M05_09.zip?raw=true) |
| 10 | Tutte le repliche e la scelta della statistica | 64–70, 96, 105, 107 | N19–N20 | [HTML](HTML/Pelago_M05_10.html?raw=true) | [ZIP](Notebook/Pelago_M05_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [02](Notebook/Pelago_M05_02.zip?raw=true) e [08](Notebook/Pelago_M05_08.zip?raw=true) in formato ZIP. Calcola le medie delle sei stazioni. Ricampiona le stazioni con il bootstrap e riporta l’intervallo ottenuto per la media.

**Per la discussione** · Perché quattro provini della stessa stazione possono dare meno informazione di quattro stazioni diverse?

### Esplora con Lab Geo

Apri la [lezione di Pelago](https://marzione00.github.io/Lab_Geo/#lezione-M05) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Campionare per misure o per stazioni](https://marzione00.github.io/Lab_Geo/#laboratorio/m05-estimandi)
- [Stabilità numerica di un quantile bootstrap](https://marzione00.github.io/Lab_Geo/#laboratorio/m05-precisione)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Pelago_M05/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Pelago_M05.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i calcoli bastano i pacchetti distribuiti con R.

Il laboratorio **Distribuzione campionaria** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Pelago_M05.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M04 · Aurea](../M04_Aurea/) · [Indice del corso](../../) · [M06 · Gemina →](../M06_Gemina/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
