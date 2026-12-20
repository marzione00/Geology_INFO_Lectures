# M07 · Aurora

## Relazioni tra variabili e regressione

Dalla geometria dei fossili alla verifica delle previsioni su dati separati.

[Presentazione PDF](Aurora_M07_Regressione.pdf) · [Modulo completo · ZIP](Aurora_M07_R_commentato.zip?raw=true) · [Guida ai sorgenti](Sorgenti/LEGGIMI.txt)

### Scegli un capitolo

- **Per leggere** scarica l’HTML e aprilo nel browser. Con **Scarica ZIP** ottieni lo stesso progetto della tabella.
- **Per usare [R Lab](https://marzione00.github.io/R_Lab/)** salva il lavoro aperto con **Gestisci progetto → Backup ZIP**. Scegli **Script e progetto → Apri progetto ZIP**, seleziona lo ZIP del capitolo senza estrarlo e avvia R. Nel notebook premi **Esegui tutto**.
- **Per usare RStudio** estrai lo stesso ZIP in una cartella separata. Apri il file `.Rproj` e poi il `.Rmd`. Esegui i blocchi in ordine.

Nel capitolo 01 il pacchetto `readxl` è facoltativo per il confronto con Excel. Il percorso sui CSV funziona anche senza.

| Capitolo | Argomento | Lettura | R Lab e RStudio |
|:--|:--|:--:|:--:|
| 01 | Dalla misura del fossile alla domanda di previsione | [HTML](HTML/Aurora_M07_01.html?raw=true) | [ZIP](Notebook/Aurora_M07_01.zip?raw=true) |
| 02 | Che cosa misura la correlazione? | [HTML](HTML/Aurora_M07_02.html?raw=true) | [ZIP](Notebook/Aurora_M07_02.zip?raw=true) |
| 03 | Dai diametri alla retta dei minimi quadrati | [HTML](HTML/Aurora_M07_03.html?raw=true) | [ZIP](Notebook/Aurora_M07_03.zip?raw=true) |
| 04 | Dalla variabilità del campione alla previsione | [HTML](HTML/Aurora_M07_04.html?raw=true) | [ZIP](Notebook/Aurora_M07_04.zip?raw=true) |
| 05 | Che cosa resta nei residui | [HTML](HTML/Aurora_M07_05.html?raw=true) | [ZIP](Notebook/Aurora_M07_05.zip?raw=true) |
| 06 | Confrontare i morfotipi a parità di diametro | [HTML](HTML/Aurora_M07_06.html?raw=true) | [ZIP](Notebook/Aurora_M07_06.zip?raw=true) |
| 07 | Dal diametro alla probabilità di osservare Spiky | [HTML](HTML/Aurora_M07_07.html?raw=true) | [ZIP](Notebook/Aurora_M07_07.zip?raw=true) |
| 08 | Scegliere una formula con la validazione incrociata | [HTML](HTML/Aurora_M07_08.html?raw=true) | [ZIP](Notebook/Aurora_M07_08.zip?raw=true) |
| 09 | Prevedere il diametro interno sui casi di test | [HTML](HTML/Aurora_M07_09.html?raw=true) | [ZIP](Notebook/Aurora_M07_09.zip?raw=true) |
| 10 | Due domande per gli stessi fossili | [HTML](HTML/Aurora_M07_10.html?raw=true) | [ZIP](Notebook/Aurora_M07_10.zip?raw=true) |

### Dal laboratorio al progetto

**Prova consigliata** · [Programma UniMi](../../PROGRAMMA.md) · [Guida al progetto](../../Progetto/)

Inizia dai capitoli [03](Notebook/Aurora_M07_03.zip?raw=true) e [05](Notebook/Aurora_M07_05.zip?raw=true) in formato ZIP. Individua il fossile con il massimo residuo assoluto e quello con la massima distanza di Cook. Confronta le loro posizioni nel grafico.

**Per la discussione** · Il fossile più lontano dalla retta è anche quello che ne modifica di più la stima?

### Esplora con Lab Geo

Apri la [lezione di Aurora](https://marzione00.github.io/Lab_Geo/#lezione-M07) o passa a un esperimento. Prima di cambiare un parametro, annota il risultato che ti aspetti.

- [Dominio osservato ed estrapolazione](https://marzione00.github.io/Lab_Geo/#laboratorio/m07-dominio)
- [Complessità e prestazione su nuovi dati](https://marzione00.github.io/Lab_Geo/#laboratorio/m07-validazione)

Nell’atlante esterno puoi ancora trovare la voce *Annula*. Per seguire Aurora usa il codice **M07**.

### Se hai scaricato il modulo completo

1. Salva il PDF e lo ZIP del modulo nella stessa cartella. Estrai lo ZIP accanto al PDF, mantenendo le sottocartelle.
2. Per leggere le lezioni nel browser apri **`Aurora_M07/Aurora_M07_00_Indice.html`**.
3. Per eseguire il codice in RStudio apri `Aurora_M07.Rproj` nella cartella estratta. Scegli un file `.Rmd` ed esegui i blocchi in ordine.

Il volume commentato affianca i dati dei fossili alle analisi. Esplora la retta nel laboratorio interattivo oppure importa in R Lab lo ZIP del singolo capitolo. Il confronto con Excel è facoltativo e usa `readxl`.

[Guida per gli studenti](../../GUIDA.md) · [Come risolvere i problemi frequenti](../../GUIDA.md#problemi-frequenti)

---

[← M06 · Gemina](../M06_Gemina/) · [Indice del corso](../../) · [M08 · Polychroma →](../M08_Polychroma/)

Marzio De Corato · GeoStat Lab · [CC BY-NC-SA 4.0](../../LICENSE)
