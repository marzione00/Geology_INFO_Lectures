# M11 · Locus

## Statistica spaziale

Dalle coordinate dei siti alla previsione in un’area esclusa dall’analisi. Esplora come la scelta dei vicini e della scala modifica la carta.

[Presentazione PDF](Locus_M11_statistica_spaziale.pdf) · [Modulo completo · ZIP](Locus_M11_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

I pacchetti richiesti compaiono accanto allo ZIP. In R Lab usa **Pacchetti → Ripristina pacchetti progetto** prima di eseguire il codice. [Istruzioni anche per RStudio](../../GUIDA.md#pacchetti-per-capitolo).

| Capitolo | Argomento | Slide | Esercizi | Lettura | R Lab e RStudio |
|:--|:--|:--|:--|:--:|:--:|
| 01 | Quando due coordinate plausibili portano altrove | 5–16, 18 | N01–N02 | [HTML](HTML/Locus_M11_01.html?raw=true) | [ZIP](Notebook/Locus_M11_01.zip?raw=true) |
| 02 | La diagonale della griglia e l’arco sulla Terra | 19–24 | N03–N04 | [HTML](HTML/Locus_M11_02.html?raw=true) | [ZIP](Notebook/Locus_M11_02.zip?raw=true) |
| 03 | Cambiare sistema conservando il luogo | 25–31 | N05–N06 | [HTML](HTML/Locus_M11_03.html?raw=true) | [ZIP](Notebook/Locus_M11_03.zip?raw=true) · `sf` |
| 04 | Dalla carta dei punti al confine tra due aree | 7–8, 32–36 | N07–N08 | [HTML](HTML/Locus_M11_04.html?raw=true) | [ZIP](Notebook/Locus_M11_04.zip?raw=true) |
| 05 | Sovrapposizioni e raggi di ricerca | 37–43 | N09–N10 | [HTML](HTML/Locus_M11_05.html?raw=true) | [ZIP](Notebook/Locus_M11_05.zip?raw=true) |
| 06 | Quale vicino conta di più? | 44–55 | N11–N12 | [HTML](HTML/Locus_M11_06.html?raw=true) | [ZIP](Notebook/Locus_M11_06.zip?raw=true) |
| 07 | La carta osservata fra cento carte possibili | 56–70 | N13–N14 | [HTML](HTML/Locus_M11_07.html?raw=true) | [ZIP](Notebook/Locus_M11_07.zip?raw=true) |
| 08 | Molte coppie, poca copertura | 71–84 | N15–N16 | [HTML](HTML/Locus_M11_08.html?raw=true) | [ZIP](Notebook/Locus_M11_08.zip?raw=true) |
| 09 | Dare peso a un blocco o a una distanza | 85–95 | N17–N18 | [HTML](HTML/Locus_M11_09.html?raw=true) | [ZIP](Notebook/Locus_M11_09.zip?raw=true) |
| 10 | Prevedere a Est e consegnare la carta | 96–99, 105–108 | N19–N20 | [HTML](HTML/Locus_M11_10.html?raw=true) | [ZIP](Notebook/Locus_M11_10.zip?raw=true) · `sf` |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [06](Notebook/Locus_M11_06.zip?raw=true) e [10](Notebook/Locus_M11_10.zip?raw=true) in formato ZIP. Confronta l’errore assoluto medio dei tre metodi sui 24 siti a est. Per il metodo a distanza inversa (IDW) esamina anche l’errore per fascia di distanza.

**Per la discussione** · Quanto ti fidi della carta nei punti più lontani dalle stazioni di misura?

### Esplora con Lab Geo

Apri la [lezione di Locus](https://marzione00.github.io/Lab_Geo/#lezione-M11) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Dato puntuale e supporto areale](https://marzione00.github.io/Lab_Geo/#laboratorio/m11-supporto)
- [Kriging ordinario e incertezza condizionata](https://marzione00.github.io/Lab_Geo/#laboratorio/m11-kriging)

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Locus_M11/00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Locus_M11.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Per i capitoli 03 e 10 installa anche `sf`.

Il laboratorio **Interpolazione spaziale** si apre nel browser da `Laboratorio.html`. Per confrontare i calcoli con Excel apri `Dati/Locus_M11.xlsx` e parti dal foglio *Percorso*. Per R Lab importa lo ZIP del capitolo da `R_Lab/` senza estrarlo.

Ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali e i numeri delle slide al PDF di questo modulo.

Se il lettore PDF blocca i collegamenti ai notebook, apri il capitolo dall’indice HTML.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M10 · Futura](../M10_Futura/) · [Indice del corso](../../) · [M12 · Tessera →](../M12_Tessera/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
