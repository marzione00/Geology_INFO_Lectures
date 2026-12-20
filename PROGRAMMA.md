# Statistica e analisi dei dati per le scienze della Terra

Corso per l’Università degli Studi di Milano · **Parte di informatica** a cura di **Marzio De Corato**

[Indice del corso](README.md) · [Avvio in R Lab e RStudio](GUIDA.md) · [Preparare il progetto](Progetto/)

Questa pagina collega gli obiettivi dell’insegnamento ai laboratori di informatica di GeoStat Lab. Le proposte di esercitazione servono a organizzare lo studio individuale.

## Obiettivi e prerequisiti

Imparerai a gestire e analizzare dati geologici e ambientali in R. Lungo il percorso userai la statistica per scegliere come descrivere le misure, confrontare campioni e interpretare fenomeni che variano nel tempo e nello spazio. Una parte del lavoro consiste nel rendere comprensibili e ripetibili le scelte fatte durante l’analisi.

Servono **conoscenze di base di matematica**. Non è richiesta esperienza di programmazione in R. Per iniziare prova [il primo calcolo in Terra](GUIDA.md#prima-prova-in-r-lab).

## Programma

1. **Programmazione e qualità dei dati.** Strutture dati e funzioni in R, importazione di file, trasformazione e integrazione di tabelle, controllo delle misure e rappresentazione grafica. Parti da [Terra](Moduli/M01_Terra/), [Tellus](Moduli/M02_Tellus/) e [Iride](Moduli/M03_Iride/).
2. **Statistica e incertezza.** Statistica descrittiva, probabilità, simulazione, campionamento, stima e inferenza. Dal confronto dei grafici in [Iride](Moduli/M03_Iride/) passa ad [Aurea](Moduli/M04_Aurea/), [Pelago](Moduli/M05_Pelago/) e [Gemina](Moduli/M06_Gemina/).
3. **Modelli e dati multivariati.** Regressione e diagnosi dei residui in [Aurora](Moduli/M07_Aurora/), riduzione dimensionale e raggruppamento dei campioni in [Polychroma](Moduli/M08_Polychroma/). Per confrontare i gruppi scoperti nei dati con la previsione di una classe nota, prova anche [Aurora 07 · ZIP](Moduli/M07_Aurora/Notebook/Aurora_M07_07.zip?raw=true) e il [complemento sulla classificazione](Complementi/PDF/M16_Classificazione_e_validazione.pdf).
4. **Tempo e territorio.** Analisi e previsione di serie temporali ambientali in [Borealis](Moduli/M09_Borealis/) e [Futura](Moduli/M10_Futura/). Analisi spaziale, interpolazione e rappresentazione cartografica in [Locus](Moduli/M11_Locus/). Dati raster, telerilevamento e morfometria in [Tessera](Moduli/M12_Tessera/).
5. **Analisi riproducibili.** Dalla domanda sui dati alla discussione dei risultati. In ogni modulo puoi documentare i passaggi in uno script o in un notebook R Markdown. Per seguire un caso completo usa la [guida al progetto](Progetto/).

## Risultati di apprendimento

Al termine del percorso dovresti essere in grado di svolgere queste attività e spiegarne le ragioni.

| Competenza | Come puoi verificarla sul tuo lavoro |
|:--|:--|
| Organizzare, verificare e rappresentare dati scientifici | Ricostruisci l’origine di una riga, riconosci duplicati e valori mancanti e prepara un grafico con unità e legenda. |
| Scrivere procedure in R | Riparti dai dati originali in una sessione pulita, richiama una funzione e ricrea la tabella e la figura che presenti. |
| Scegliere e applicare un metodo | Motiva quale misura vuoi stimare, quali osservazioni puoi confrontare e come controlli il risultato. |
| Interpretare i risultati e valutarne l’incertezza | Quantifica l’effetto delle scelte, discuti i limiti dei dati e chiarisci fino a dove puoi estendere la conclusione. |

## Percorso di laboratorio

Le lezioni si alternano a esercitazioni al computer, simulazioni e analisi di dati delle scienze della Terra. Ogni riga propone **due capitoli da cui partire**. I numeri scaricano lo ZIP del capitolo. Il nome del modulo apre l’indice completo con le slide e tutte le versioni HTML.

| Modulo | Un’attività da saper svolgere | ZIP consigliati |
|:--|:--|:--:|
| [M01 · Terra](Moduli/M01_Terra/) | Organizzare misure in un vettore e calcolare una media con una funzione di R. | [00](Moduli/M01_Terra/Notebook/Terra_M01_00.zip?raw=true) · [00a](Moduli/M01_Terra/Notebook/Terra_M01_00a.zip?raw=true) |
| [M02 · Tellus](Moduli/M02_Tellus/) | Verificare gli identificativi e collegare ogni prelievo ai dati della sua stazione. | [01](Moduli/M02_Tellus/Notebook/Tellus_M02_01.zip?raw=true) · [05](Moduli/M02_Tellus/Notebook/Tellus_M02_05.zip?raw=true) |
| [M03 · Iride](Moduli/M03_Iride/) | Scegliere una sintesi dei diametri e rappresentare le misure con unità e gruppi leggibili. | [03](Moduli/M03_Iride/Notebook/Iride_M03_03.zip?raw=true) · [10](Moduli/M03_Iride/Notebook/Iride_M03_10.zip?raw=true) |
| [M04 · Aurea](Moduli/M04_Aurea/) | Simulare come le incertezze di massa e volume si propagano alla densità di un provino. | [07](Moduli/M04_Aurea/Notebook/Aurea_M04_07.zip?raw=true) · [08](Moduli/M04_Aurea/Notebook/Aurea_M04_08.zip?raw=true) |
| [M05 · Pelago](Moduli/M05_Pelago/) | Scegliere l’unità da ricampionare per stimare l’incertezza della densità media. | [02](Moduli/M05_Pelago/Notebook/Pelago_M05_02.zip?raw=true) · [08](Moduli/M05_Pelago/Notebook/Pelago_M05_08.zip?raw=true) |
| [M06 · Gemina](Moduli/M06_Gemina/) | Distinguere gruppi indipendenti e misure appaiate e interpretare il segno della differenza. | [01](Moduli/M06_Gemina/Notebook/Gemina_M06_01.zip?raw=true) · [06](Moduli/M06_Gemina/Notebook/Gemina_M06_06.zip?raw=true) |
| [M07 · Aurora](Moduli/M07_Aurora/) | Stimare la relazione tra due diametri con una retta e controllare i residui. | [03](Moduli/M07_Aurora/Notebook/Aurora_M07_03.zip?raw=true) · [05](Moduli/M07_Aurora/Notebook/Aurora_M07_05.zip?raw=true) |
| [M08 · Polychroma](Moduli/M08_Polychroma/) | Ridurre otto misure a due componenti principali e valutare il raggruppamento delle rocce. | [02](Moduli/M08_Polychroma/Notebook/Polychroma_M08_02.zip?raw=true) · [07](Moduli/M08_Polychroma/Notebook/Polychroma_M08_07.zip?raw=true) |
| [M09 · Borealis](Moduli/M09_Borealis/) | Costruire una serie mensile di CO₂ e distinguere il ciclo stagionale dalla tendenza. | [01](Moduli/M09_Borealis/Notebook/Borealis_M09_01.zip?raw=true) · [03](Moduli/M09_Borealis/Notebook/Borealis_M09_03.zip?raw=true) |
| [M10 · Futura](Moduli/M10_Futura/) | Valutare una previsione di CO₂ usando solo i dati disponibili alla data di partenza. | [01](Moduli/M10_Futura/Notebook/Futura_M10_01.zip?raw=true) · [03](Moduli/M10_Futura/Notebook/Futura_M10_03.zip?raw=true) |
| [M11 · Locus](Moduli/M11_Locus/) | Interpolare misure georeferenziate e valutare l’errore in una zona esclusa dalla stima. | [06](Moduli/M11_Locus/Notebook/Locus_M11_06.zip?raw=true) · [10](Moduli/M11_Locus/Notebook/Locus_M11_10.zip?raw=true) (`sf` per il 10) |
| [M12 · Tessera](Moduli/M12_Tessera/) | Calcolare la pendenza da un raster di quote e valutare la stabilità di un indice spettrale. | [05](Moduli/M12_Tessera/Notebook/Tessera_M12_05.zip?raw=true) · [07](Moduli/M12_Tessera/Notebook/Tessera_M12_07.zip?raw=true) |

## Materiali e strumenti

- Nella [tabella dei moduli](README.md#scegli-un-modulo) trovi presentazioni, notebook R Markdown, dati, codice R e collegamenti agli esperimenti di [Lab Geo](https://marzione00.github.io/Lab_Geo/). I moduli M02–M06 hanno anche un quaderno di esercizi.
- Puoi svolgere tutti i notebook in [R Lab](https://marzione00.github.io/R_Lab/) o in RStudio. La [guida per gli studenti](GUIDA.md) spiega quale archivio usare, come preparare i pacchetti e come conservare il lavoro.
- Nei [Complementi](Complementi/) trovi altri casi di studio e strumenti per la riproducibilità. I collegamenti a questi materiali sono proposte di approfondimento.

## Verifica e criteri di valutazione

La verifica consiste nel **presentare e discutere un progetto di analisi dei dati sviluppato in R**. I criteri sono la correttezza delle procedure, la qualità dell’analisi e la capacità di interpretare e presentare i risultati.

La [guida al progetto](Progetto/) propone esempi e domande per prepararti alla discussione. Puoi partire dai 1.096 giorni del registro meteorologico simulato e verificare quanto cambia una conclusione al variare della soglia scelta.

---

GeoStat Lab · Marzio De Corato · [CC BY-NC-SA 4.0](LICENSE) per i materiali originali del corso.
