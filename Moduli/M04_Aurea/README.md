# M04 · Aurea

## Probabilità, variabilità e simulazione

Qual è la probabilità di superare una soglia? Passa dagli eventi alle simulazioni e misura come gli errori degli strumenti si propagano nel calcolo della densità.

[Presentazione PDF](Aurea_M04_probabilita_simulazione.pdf) · [Modulo completo · ZIP](Aurea_M04_R_commentato.zip?raw=true) · [Quaderno degli esercizi](Aurea_M04_quaderno_esercizi.pdf) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Dalla singola prova alla soglia | 3–9, 26–27, 30 | N01–N02 | [HTML](HTML/Aurea_M04_01.html?raw=true) | [ZIP](Notebook/Aurea_M04_01.zip?raw=true) |
| 02 | Segnali e affioramenti | 10–13, 16–17 | N03–N04 | [HTML](HTML/Aurea_M04_02.html?raw=true) | [ZIP](Notebook/Aurea_M04_02.zip?raw=true) |
| 03 | Contare i successi in dieci prove | 18–19, 22–23, 26–32 | N05–N06 | [HTML](HTML/Aurea_M04_03.html?raw=true) | [ZIP](Notebook/Aurea_M04_03.zip?raw=true) |
| 04 | Repliche simulate e ore di osservazione | 32–37, 57–60 | N07–N08 | [HTML](HTML/Aurea_M04_04.html?raw=true) | [ZIP](Notebook/Aurea_M04_04.zip?raw=true) |
| 05 | Dai conteggi alle misure continue | 19–22, 40–42, 45, 54 | N09–N10 | [HTML](HTML/Aurea_M04_05.html?raw=true) | [ZIP](Notebook/Aurea_M04_05.zip?raw=true) |
| 06 | Dalla scala standard alla grana in millimetri | 42–47, 50–53, 55–56 | N11–N12 | [HTML](HTML/Aurea_M04_06.html?raw=true) | [ZIP](Notebook/Aurea_M04_06.zip?raw=true) |
| 07 | Dal piano di misura alla densità simulata | 48, 57–58, 62–63, 66–68 | N13–N14 | [HTML](HTML/Aurea_M04_07.html?raw=true) | [ZIP](Notebook/Aurea_M04_07.zip?raw=true) |
| 08 | Intervallo centrale e contributi alla varianza | 47, 63, 68–70, 75 | N15–N16 | [HTML](HTML/Aurea_M04_08.html?raw=true) | [ZIP](Notebook/Aurea_M04_08.zip?raw=true) |
| 09 | Errori correlati e taratura della bilancia | 63–64, 69–72, 76 | N17–N18 | [HTML](HTML/Aurea_M04_09.html?raw=true) | [ZIP](Notebook/Aurea_M04_09.zip?raw=true) |
| 10 | Dalla probabilità alla scelta dello strumento | 44–45, 57–59, 69–70, 77–80 | N19–N20 | [HTML](HTML/Aurea_M04_10.html?raw=true) | [ZIP](Notebook/Aurea_M04_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [07](Notebook/Aurea_M04_07.zip?raw=true) e [08](Notebook/Aurea_M04_08.zip?raw=true) in formato ZIP. Calcola gli intervalli centrali al 90% e al 95% delle densità simulate. Confronta le ampiezze in g/cm³ e conta le repliche incluse.

**Per la discussione** · Che cosa diventa più preciso aumentando il numero di simulazioni?

### Esplora con Lab Geo

Apri la [lezione di Aurea](https://marzione00.github.io/Lab_Geo/#lezione-M04) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Eventi e frequenze relative](https://marzione00.github.io/Lab_Geo/#laboratorio/m04-eventi)
- [Propagare incertezze correlate](https://marzione00.github.io/Lab_Geo/#laboratorio/m04-propagazione)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Aurea_M04/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Aurea_M04.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i calcoli bastano i pacchetti distribuiti con R.

Il laboratorio **Probabilità binomiale** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Aurea_M04.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M03 · Iride](../M03_Iride/) · [Indice del corso](../../) · [M05 · Pelago →](../M05_Pelago/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
