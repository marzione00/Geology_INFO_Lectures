# GeoStat Lab · Informatica per le Scienze della Terra

**Marzio De Corato** · 12 moduli · 127 capitoli in R

Se è la prima volta che usi R, comincia da [Terra](Moduli/M01_Terra/). Se hai già una tabella di misure e vuoi controllarla prima di analizzarla, parti da [Tellus](Moduli/M02_Tellus/). Per studiare la relazione fra due misure, vai ad [Aurora](Moduli/M07_Aurora/).

## Lezioni e notebook

Apri il nome del modulo per vedere i capitoli, i requisiti e le istruzioni. Puoi anche scaricare direttamente le slide e il pacchetto completo.

| Modulo | Argomento | Slide | Notebook |
|:--|:--|:--:|:--:|
| [M01 · Terra](Moduli/M01_Terra/) | Introduzione a R e all’analisi dei dati | [PDF](Moduli/M01_Terra/R_analisi_dati_completa.pdf) | [ZIP](Moduli/M01_Terra/Terra_M01_R_commentato.zip?raw=true) |
| [M02 · Tellus](Moduli/M02_Tellus/) | R e gestione dei dati | [PDF](Moduli/M02_Tellus/Tellus_M02_gestione_dati.pdf) | [ZIP](Moduli/M02_Tellus/Tellus_M02_R_commentato.zip?raw=true) |
| [M03 · Iride](Moduli/M03_Iride/) | Descrivere e visualizzare i dati | [PDF](Moduli/M03_Iride/Iride_M03_descrivere_visualizzare.pdf) | [ZIP](Moduli/M03_Iride/Iride_M03_R_commentato.zip?raw=true) |
| [M04 · Aurea](Moduli/M04_Aurea/) | Probabilità, variabilità e simulazione | [PDF](Moduli/M04_Aurea/Aurea_M04_probabilita_simulazione.pdf) | [ZIP](Moduli/M04_Aurea/Aurea_M04_R_commentato.zip?raw=true) |
| [M05 · Pelago](Moduli/M05_Pelago/) | Campionamento, stima e incertezza | [PDF](Moduli/M05_Pelago/Pelago_M05_campionamento_stima.pdf) | [ZIP](Moduli/M05_Pelago/Pelago_M05_R_commentato.zip?raw=true) |
| [M06 · Gemina](Moduli/M06_Gemina/) | Confrontare gruppi e valutare ipotesi | [PDF](Moduli/M06_Gemina/Gemina_M06_confronti_ipotesi.pdf) | [ZIP](Moduli/M06_Gemina/Gemina_M06_R_commentato.zip?raw=true) |
| [M07 · Aurora](Moduli/M07_Aurora/) | Relazioni tra variabili e regressione | [PDF](Moduli/M07_Aurora/Aurora_M07_Regressione.pdf) | [ZIP](Moduli/M07_Aurora/Aurora_M07_R_commentato.zip?raw=true) |
| [M08 · Polychroma](Moduli/M08_Polychroma/) | Analisi multivariata dei campioni | [PDF](Moduli/M08_Polychroma/Polychroma_M08_multivariata.pdf) | [ZIP](Moduli/M08_Polychroma/Polychroma_M08_R_commentato.zip?raw=true) |
| [M09 · Borealis](Moduli/M09_Borealis/) | Serie temporali ambientali | [PDF](Moduli/M09_Borealis/Borealis_M09_serie_temporali.pdf) | [ZIP](Moduli/M09_Borealis/Borealis_M09_R_commentato.zip?raw=true) |
| [M10 · Futura](Moduli/M10_Futura/) | Previsione e progetto statistico | [PDF](Moduli/M10_Futura/Futura_M10_previsione_progetto.pdf) | [ZIP](Moduli/M10_Futura/Futura_M10_R_commentato.zip?raw=true) |
| [M11 · Locus](Moduli/M11_Locus/) | Statistica spaziale | [PDF](Moduli/M11_Locus/Locus_M11_statistica_spaziale.pdf) | [ZIP](Moduli/M11_Locus/Locus_M11_R_commentato.zip?raw=true) |
| [M12 · Tessera](Moduli/M12_Tessera/) | Raster, telerilevamento e morfometria | [PDF](Moduli/M12_Tessera/Tessera_M12_raster_telerilevamento_morfometria.pdf) | [ZIP](Moduli/M12_Tessera/Tessera_M12_R_commentato.zip?raw=true) |

## Studiare offline

1. Scarica il PDF e lo ZIP del modulo. Estrai lo ZIP **accanto al PDF**, conservando la cartella interna con tutti i dati.
2. Per leggere le lezioni, apri `00_Indice.html` nel browser. In Terra apri `00_Inizia_qui.html` e in Aurora `Aurora_M07_00_Indice.html`. Per la lettura puoi fare a meno di R.
3. Per svolgere gli esercizi, apri il progetto `.Rproj` della cartella estratta in RStudio. Scegli un capitolo `.Rmd` ed esegui i blocchi dall’alto verso il basso.

Terra introduce il linguaggio in 17 capitoli. Da Tellus a Tessera, ogni modulo comprende 10 capitoli con codice commentato e dati. Nei moduli M03–M06 e M08–M12 ogni capitolo riunisce due esercizi, con i riferimenti alle slide e alle sigle originali N01–N20. L’indice del pacchetto dà accesso anche ai progetti per R Lab, alle attività Excel e al laboratorio interattivo.

I moduli M02–M06 includono un quaderno di esercizi in PDF. In ogni modulo, `Sorgenti/` raccoglie i materiali per ricostruire la presentazione. Il file `LEGGIMI.txt` spiega come rigenerare figure e calcoli.

### Come leggere il codice commentato

Nei moduli M03–M06 e M08–M12, parti dalla domanda e prova a prevedere il risultato. Le righe che iniziano con `#` spiegano le istruzioni R. Sotto ogni blocco trovi la lettura del risultato, con i valori e le unità da confrontare. Nel volume HTML puoi nascondere e mostrare i commenti.

Tra la parte A e la parte B trovi **Prima di proseguire**. Prova il comando nella console, poi apri **Controlla il ragionamento**. Se vuoi seguire anche i calcoli delle funzioni del corso, nella cartella estratta apri `R/funzioni_notebook.R`.

## Altri percorsi

- [Complementi](Complementi/) raccoglie il confronto tra R e Python di T00, gli approfondimenti M13–M16 e gli undici progetti P01–P11.
- Nell’[archivio prima del riordino](https://github.com/marzione00/Geology_INFO_Lectures/tree/archivio/prima-del-riordino-2026-12) restano disponibili i 240 notebook precedenti, i pacchetti completi, le versioni alternative delle lezioni e i materiali 2025–2026.

## Licenza

I materiali originali del corso sono distribuiti con licenza [CC BY-NC-SA 4.0](LICENSE). Per citare una lezione indica Marzio De Corato, *GeoStat Lab*, il titolo del modulo, l’anno e il collegamento al materiale. I dati e le risorse di terzi conservano le proprie licenze e attribuzioni.
