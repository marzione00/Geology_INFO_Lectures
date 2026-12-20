# M12 · Tessera

## Raster, telerilevamento e morfometria

Segui una misura dal centro della cella alla sintesi territoriale. Controlla l’orientamento della griglia, calcola la pendenza e confronta risoluzioni diverse.

[Presentazione PDF](Tessera_M12_raster_telerilevamento_morfometria.pdf) · [Modulo completo · ZIP](Tessera_M12_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

I pacchetti richiesti compaiono accanto allo ZIP. In R Lab usa **Pacchetti → Ripristina pacchetti progetto** prima di eseguire il codice. [Istruzioni anche per RStudio](../../GUIDA.md#pacchetti-per-capitolo).

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Riconoscere il Nord in una tabella di quote | 5–7, 11–14 | N01–N02 | [HTML](HTML/Tessera_M12_01.html?raw=true) | [ZIP](Notebook/Tessera_M12_01.zip?raw=true) |
| 02 | Localizzare le celle senza misura | 8–10, 15–17, 19–24 | N03–N04 | [HTML](HTML/Tessera_M12_02.html?raw=true) | [ZIP](Notebook/Tessera_M12_02.zip?raw=true) · `terra` |
| 03 | Dal ritaglio della carta agli ettari | 25–28, 31–32 | N05–N06 | [HTML](HTML/Tessera_M12_03.html?raw=true) | [ZIP](Notebook/Tessera_M12_03.zip?raw=true) |
| 04 | Quote da mediare e classi da conservare | 34–37, 39–41, 47 | N07–N08 | [HTML](HTML/Tessera_M12_04.html?raw=true) | [ZIP](Notebook/Tessera_M12_04.zip?raw=true) · `terra` |
| 05 | Misurare la pendenza su un piano di prova | 51, 53–55, 57–61, 66 | N09–N10 | [HTML](HTML/Tessera_M12_05.html?raw=true) | [ZIP](Notebook/Tessera_M12_05.zip?raw=true) |
| 06 | Leggere un versante al variare della luce | 63–65, 67–71, 74, 76 | N11–N12 | [HTML](HTML/Tessera_M12_06.html?raw=true) | [ZIP](Notebook/Tessera_M12_06.zip?raw=true) |
| 07 | Quando un indice spettrale diventa instabile | 78–82, 84–90 | N13–N14 | [HTML](HTML/Tessera_M12_07.html?raw=true) | [ZIP](Notebook/Tessera_M12_07.zip?raw=true) |
| 08 | Dalla media di zona alla distanza fra celle | 91–97 | N15–N16 | [HTML](HTML/Tessera_M12_08.html?raw=true) | [ZIP](Notebook/Tessera_M12_08.zip?raw=true) |
| 09 | Blocchi per il campionamento, finestre per la lettura | 98–105 | N17–N18 | [HTML](HTML/Tessera_M12_09.html?raw=true) | [ZIP](Notebook/Tessera_M12_09.zip?raw=true) · `terra` |
| 10 | Consegnare pendenze sulla griglia giusta | 43–45, 48, 83, 106–108 | N19–N20 | [HTML](HTML/Tessera_M12_10.html?raw=true) | [ZIP](Notebook/Tessera_M12_10.zip?raw=true) · `terra` |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [05](Notebook/Tessera_M12_05.zip?raw=true) e [07](Notebook/Tessera_M12_07.zip?raw=true) in formato ZIP. Controlla la pendenza su un piano noto. Nella carta dell’indice spettrale distingui le celle escluse e indica la soglia adottata per il denominatore.

**Per la discussione** · Quale interpretazione sbagliata suggerirebbe una carta che mostra con lo stesso colore gli zeri e le celle escluse?

### Esplora con Lab Geo

Apri la [lezione di Tessera](https://marzione00.github.io/Lab_Geo/#lezione-M12) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Geometria di una griglia raster](https://marzione00.github.io/Lab_Geo/#laboratorio/m12-griglia)
- [Dimensioni del raster e memoria](https://marzione00.github.io/Lab_Geo/#laboratorio/m12-memoria)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Tessera_M12/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Tessera_M12.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i capitoli 02, 04, 09 e 10 installa anche `terra`.

Il laboratorio **Quote e aree raster** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Tessera_M12.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

Se il lettore PDF blocca i collegamenti ai notebook, apri il capitolo dall’indice HTML.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M11 · Locus](../M11_Locus/) · [Indice del corso](../../) · [Complementi →](../../Complementi/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
