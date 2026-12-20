# M09 · Borealis

## Serie temporali ambientali

Leggi le oscillazioni della CO₂ a partire dalle date e dalle misure settimanali. Separa stagione, tendenza e dipendenza nel tempo.

[Presentazione PDF](Borealis_M09_serie_temporali.pdf) · [Modulo completo · ZIP](Borealis_M09_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

I pacchetti richiesti compaiono accanto allo ZIP. In R Lab usa **Pacchetti → Ripristina pacchetti progetto** prima di eseguire il codice. [Istruzioni anche per RStudio](../../GUIDA.md#pacchetti-per-capitolo).

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Dalle settimane ai mesi della CO₂ | 3–11, 15–19 | N01–N02 | [HTML](HTML/Borealis_M09_01.html?raw=true) | [ZIP](Notebook/Borealis_M09_01.zip?raw=true) |
| 02 | Una serie con il calendario giusto | 12–17, 24–25 | N03–N04 | [HTML](HTML/Borealis_M09_02.html?raw=true) | [ZIP](Notebook/Borealis_M09_02.zip?raw=true) |
| 03 | La stagione e le finestre di tredici mesi | 26–33 | N05–N06 | [HTML](HTML/Borealis_M09_03.html?raw=true) | [ZIP](Notebook/Borealis_M09_03.zip?raw=true) |
| 04 | Curve locali e anomalie di temperatura | 34–37 | N07–N08 | [HTML](HTML/Borealis_M09_04.html?raw=true) | [ZIP](Notebook/Borealis_M09_04.zip?raw=true) |
| 05 | Ricostruire una serie e riconoscerne la memoria | 38–39, 53–67 | N09–N10 | [HTML](HTML/Borealis_M09_05.html?raw=true) | [ZIP](Notebook/Borealis_M09_05.zip?raw=true) |
| 06 | Le coppie a ritardo uno e il correlogramma | 40–53, 61 | N11–N12 | [HTML](HTML/Borealis_M09_06.html?raw=true) | [ZIP](Notebook/Borealis_M09_06.zip?raw=true) |
| 07 | Quando differenziare cambia la dipendenza | 64–67, 70–71, 77–81 | N13–N14 | [HTML](HTML/Borealis_M09_07.html?raw=true) | [ZIP](Notebook/Borealis_M09_07.zip?raw=true) |
| 08 | Tendenza, incrementi e ipotesi dei test | 68–71, 82–96 | N15–N16 | [HTML](HTML/Borealis_M09_08.html?raw=true) | [ZIP](Notebook/Borealis_M09_08.zip?raw=true) · `tseries` |
| 09 | Una differenza mensile o un confronto fra anni? | 72–76, 97–106 | N17–N18 | [HTML](HTML/Borealis_M09_09.html?raw=true) | [ZIP](Notebook/Borealis_M09_09.zip?raw=true) · `tseries` |
| 10 | Quattro date per un incremento stagionale | 74–81, 100–104 | N19–N20 | [HTML](HTML/Borealis_M09_10.html?raw=true) | [ZIP](Notebook/Borealis_M09_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [01](Notebook/Borealis_M09_01.zip?raw=true) e [03](Notebook/Borealis_M09_03.zip?raw=true) in formato ZIP. Conta le osservazioni per mese. Calcola la media da gennaio 1985 a gennaio 1986 e collocala nel grafico con la finestra centrata e con quella retrospettiva.

**Per la discussione** · Quali mesi futuri entrano nella media mobile centrata che attribuisci a luglio?

### Esplora con Lab Geo

Apri la [lezione di Borealis](https://marzione00.github.io/Lab_Geo/#lezione-M09) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Calendario e osservazioni mancanti](https://marzione00.github.io/Lab_Geo/#laboratorio/m09-calendario)
- [Diagnosi ADF e KPSS mediante simulazione](https://marzione00.github.io/Lab_Geo/#laboratorio/m09-diagnosi)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Borealis_M09/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Borealis_M09.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i capitoli 08 e 09 installa anche `tseries`.

Il laboratorio **Medie mobili** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Borealis_M09.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M08 · Polychroma](../M08_Polychroma/) · [Indice del corso](../../) · [M10 · Futura →](../M10_Futura/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
