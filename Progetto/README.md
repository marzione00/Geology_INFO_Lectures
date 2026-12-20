# Il progetto di analisi dei dati in R

**Statistica e analisi dei dati per le scienze della Terra**

Corso per l’Università degli Studi di Milano · Informatica

[Programma](../PROGRAMMA.md) · [Guida a R Lab e RStudio](../GUIDA.md) · [Tutti i moduli](../README.md#scegli-un-modulo)

La verifica dell’apprendimento consiste nella **presentazione e discussione di un progetto sviluppato in R**. Il percorso qui sotto è una proposta per esercitarti. Puoi usare le domande di questa pagina anche se nel tuo progetto lavori con dati diversi.

## Prova il caso della pioggia

[Notebook guida ZIP](Progetto_pioggia.zip?raw=true) · [Esempio interattivo HTML](Pioggia.html) · [Apri R Lab](https://marzione00.github.io/R_Lab/)

In quale anno ha piovuto più spesso? Per rispondere hai il registro giornaliero di una stazione simulata fra il 2022 e il 2024. Prima di calcolare, stabilisci che cosa conta come giorno di pioggia.

1. **Esplora la domanda.** Scarica [Pioggia.html](Pioggia.html) con **Download raw file** e aprilo nel browser. Prova le soglie di 1 e 10 mm. Osserva le percentuali e spiega perché alzare la soglia può cambiare l’ordine degli anni. La pagina funziona anche offline.
2. **Ripeti il calcolo.** Scarica [Progetto_pioggia.zip](Progetto_pioggia.zip?raw=true) dalla pagina HTML o da qui. In R Lab salva il lavoro aperto con **Gestisci progetto → Backup ZIP**, scegli **Script e progetto → Apri progetto ZIP** e importa l’archivio compresso. Avvia R e premi **Esegui tutto**. In RStudio estrai lo stesso archivio, apri `Progetto_pioggia.Rproj` e poi `Progetto_pioggia.Rmd`.
3. **Cambia una scelta.** In `soglie <- c(1, 10)` sostituisci 1 con 5. Scrivi la tua previsione, riesegui il notebook e confronta i risultati con il cursore. Aggiorna la didascalia e la conclusione usando i nuovi valori.
4. **Prepara la discussione.** Nella sezione *Prepara la discussione* dell’HTML puoi prendere appunti e scaricare la tua scaletta in formato testo. Salvala prima di chiudere la pagina.

<details>
<summary>Controlla i risultati dopo aver fatto la tua previsione</summary>

| Anno | Giorni osservati | Almeno 1 mm | Almeno 5 mm | Almeno 10 mm |
|:--|--:|--:|--:|--:|
| 2022 | 365 | 95 (26,0%) | 58 (15,9%) | 34 (9,3%) |
| 2023 | 365 | 95 (26,0%) | 50 (13,7%) | 21 (5,8%) |
| 2024 | 366 | 105 (28,7%) | 65 (17,8%) | 29 (7,9%) |

Il 2024 precede il 2022 alle soglie di 1 e 5 mm. A 10 mm passa in testa il 2022. Per capire perché, sottrai i conteggi a 10 mm da quelli a 1 mm. Nella fascia da 1 mm incluso a 10 mm esclusi il 2024 conta 76 giorni e il 2022 ne conta 61. La differenza è di 15 giorni.

La graduatoria dipende dal criterio scelto. Questi tre anni simulati sono sufficienti per descrivere il registro e troppo pochi per concludere che il clima stia cambiando.

</details>

Lo ZIP contiene il notebook con sette blocchi, lo script `Frequenze.R` con una funzione commentata, i dati `dati/meteo.csv` di [Terra](../Moduli/M01_Terra/), il progetto RStudio e le istruzioni. Per i calcoli basta R base. La funzione viene provata anche su tre giorni costruiti apposta per controllare come si tratta un valore uguale alla soglia.

## Dal caso guidato al tuo progetto

| Passaggio | Una domanda utile | Un possibile riscontro |
|:--|:--|:--|
| Definire il problema | Quale quantità vuoi descrivere, confrontare o prevedere? | Una domanda che indichi popolazione, periodo e unità di misura. |
| Capire i dati | Che cosa rappresenta una riga? Più righe possono riferirsi allo stesso sito? | Una breve descrizione della provenienza, delle variabili e dei legami tra tabelle. |
| Controllare le misure | Quali errori modificherebbero la risposta? | Un controllo in R su duplicati, date, valori mancanti o coordinate. |
| Giustificare il metodo | Perché questo metodo è adatto alla domanda? | Un confronto con una regola più semplice o con una diversa scelta di analisi. |
| Comunicare il risultato | Cosa dovrebbe capire chi guarda la figura? | Un grafico leggibile con unità e didascalia, accompagnato da un risultato numerico. |
| Esplicitare l’incertezza | Quale parte della conclusione potrebbe cambiare con altri dati o altre ipotesi? | Un intervallo, un errore su dati di verifica o una prova di sensibilità, motivati in base alla domanda. |

### Rendere il lavoro ripetibile

Conserva i dati originali e registra le trasformazioni nel codice. Usa percorsi relativi alla cartella di progetto. Spiega le esclusioni e, se usi simulazioni, imposta e riporta il seme casuale. Prova a riaprire il progetto in una sessione pulita e a ricreare la figura principale senza operazioni manuali. Verifica che i numeri nella presentazione corrispondano a quelli appena calcolati.

Per un esempio più ampio consulta [M15 · Riproducibilità e progetto di analisi](../Complementi/PDF/M15_Riproducibilita_e_progetto_di_analisi.pdf). Tra gli [esercizi di M15](../Complementi/Laboratori/R/M15/Esercizi/) trovi il dizionario dei dati (N02), i controlli (N10), il registro delle decisioni (N14) e la ripetizione dell’analisi (N20). Per eseguire questi script apri `Complementi/Laboratori/R/Corso_Geologia.Rproj` nella copia completa del corso.

## Un secondo esempio con i fossili

In [Futura](../Moduli/M10_Futura/) puoi seguire un problema di previsione. Dato il diametro totale di un fossile, quanto bene riesci a stimare il diametro interno su esemplari mai usati per adattare la retta?

- [05 · Parte B](../Moduli/M10_Futura/Notebook/Futura_M10_05.zip?raw=true) per identificare la domanda, l’unità osservata e i controlli sul registro.
- [06 · Confronto tra previsioni](../Moduli/M10_Futura/Notebook/Futura_M10_06.zip?raw=true) per confrontare la retta con la media stimata sui dati di addestramento e ispezionare gli errori.
- [07 · Parte A](../Moduli/M10_Futura/Notebook/Futura_M10_07.zip?raw=true) per comunicare l’errore nella stessa unità dei diametri e discutere i limiti della verifica.
- [10 · Parte A](../Moduli/M10_Futura/Notebook/Futura_M10_10.zip?raw=true) per osservare come un duplicato possa alterare il risultato.

I numeri dei capitoli scaricano i singoli ZIP. Per altri casi, dai pori delle rocce alla classificazione delle stazioni, esplora i progetti **P01–P11** nei [Complementi](../Complementi/).

## Come prepararti alla discussione

I tre criteri della scheda di insegnamento sono riportati nella prima colonna. Le domande nella seconda colonna sono suggerimenti per provare a esporre il tuo lavoro.

| Criterio di valutazione | Domanda per esercitarti |
|:--|:--|
| Correttezza delle procedure | Puoi mostrare il passaggio che crea il risultato principale e un controllo che rileverebbe un errore? |
| Qualità dell’analisi | Perché hai scelto questo metodo? Che cosa cambia se modifichi una scelta ragionevole? |
| Capacità di interpretare e presentare i risultati | Come spiegheresti la figura a chi non ha visto il codice? Quale conclusione puoi sostenere e dove si ferma la tua evidenza? |

Prova a cominciare dalla domanda scientifica. Mostra la figura che risponde meglio, spiega il confronto decisivo e chiudi indicando un limite e un dato che sarebbe utile raccogliere.

---

GeoStat Lab · Marzio De Corato · [CC BY-NC-SA 4.0](../LICENSE) per i materiali originali del corso.
