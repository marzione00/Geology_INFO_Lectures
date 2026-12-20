# Guida per gli studenti · GeoStat Lab

**Statistica e analisi dei dati per le scienze della Terra** · UniMi · Informatica

[Indice del corso](README.md) · [Programma](PROGRAMMA.md) · [Progetto](Progetto/) · [R Lab](https://marzione00.github.io/R_Lab/) · [Lab Geo](https://marzione00.github.io/Lab_Geo/) · [Pacchetti](#pacchetti-per-capitolo) · [Aiuto](#problemi-frequenti)

**Tutti i 127 notebook in R dei moduli M01–M12 si possono eseguire sia in R Lab nel browser sia in RStudio sul computer.** Per iniziare basta uno ZIP di capitolo. Puoi cambiare ambiente in seguito usando gli stessi dati e lo stesso codice.

## Come usare il corso

1. **Se cominci da zero**, segui la [prima prova in R Lab](#prima-prova-in-r-lab) o [in RStudio](#lo-stesso-capitolo-in-rstudio). Bastano conoscenze di base di matematica.
2. **Per scegliere cosa esercitare**, consulta il [percorso di laboratorio](PROGRAMMA.md#percorso-di-laboratorio). In ogni modulo trovi una prova consigliata e una domanda da discutere.
3. **Per preparare il progetto in R**, segui l’[esempio sulla pioggia](Progetto/). Il [notebook guida](Progetto/Progetto_pioggia.zip?raw=true) si aggiunge ai 127 capitoli e si apre con la stessa procedura. Se hai scaricato l’intero corso, apri `Indice.html` e scegli **Apri l’esempio**.

## Scegli il materiale

Dall’[indice dei moduli](README.md#scegli-un-modulo) apri il nome della lezione. Nella pagina del modulo cerca il capitolo assegnato. Per esempio, se trovi scritto **M03 · 03**, apri [Iride](Moduli/M03_Iride/) e cerca la riga **03 · Centro e dispersione delle misure**.

| Nella pagina del modulo | Che cosa scarichi | Come lo usi |
|:--|:--|:--|
| [HTML di Iride 03](Moduli/M03_Iride/HTML/Iride_M03_03.html?raw=true) | Una lezione con spiegazioni, codice e risultati | Apri il file locale nel browser. In alto puoi scaricare anche lo ZIP incorporato, senza connessione. |
| [ZIP di Iride 03](Moduli/M03_Iride/Notebook/Iride_M03_03.zip?raw=true) | Un progetto con un solo notebook e i dati necessari | In R Lab importalo compresso. In RStudio estrailo in una nuova cartella. |
| [Modulo completo](Moduli/M03_Iride/Iride_M03_R_commentato.zip?raw=true) | Tutto il materiale di laboratorio di Iride | Estrailo e apri l’indice interno. Gli ZIP per R Lab sono nella sottocartella `R_Lab/`. |
| [Slide](Moduli/M03_Iride/Iride_M03_descrivere_visualizzare.pdf) | La presentazione in PDF | Usa la colonna *Slide* per ritrovare le pagine del capitolo. |

Se GitHub mostra il sorgente HTML, usa **Download raw file** o **Salva link con nome** sul collegamento della tabella. Verifica che il nome finisca in `.html` e apri il file scaricato con il browser. Puoi leggere la pagina e consultare le figure senza avviare R.

## Prima prova in R Lab

Parti da [Terra](Moduli/M01_Terra/), capitolo **00 · Il primo incontro con R**. Scarica [Terra_M01_00.zip](Moduli/M01_Terra/Notebook/Terra_M01_00.zip?raw=true) e lascialo compresso. Puoi tenere a fianco [la lezione in HTML](Moduli/M01_Terra/HTML/Terra_M01_00.html?raw=true).

1. Apri **[R Lab](https://marzione00.github.io/R_Lab/)**. Se stai già lavorando a un altro progetto, scegli **Gestisci progetto → Backup ZIP** e conserva la copia. L’apertura del nuovo progetto sostituisce i file e gli oggetti correnti.
2. Nella barra del terminale scegli **Script e progetto → Apri progetto ZIP**. Seleziona `Terra_M01_00.zip`. Controlla la provenienza del file e conferma l’apertura. Lo ZIP contiene il documento, i dati e le istruzioni per l’app.
3. Controlla il titolo **00 · Il primo incontro con R** nella scheda del notebook. Se richiesto, leggi l’avviso e premi **Avvia R**. Attendi che la sessione sia pronta. Il primo avvio richiede una connessione.
4. Per questa prova non servono pacchetti aggiuntivi. Negli altri capitoli controlla [la tabella](#pacchetti-per-capitolo) prima di avviare i calcoli.
5. Vai a *Espressioni e risultati*. Premi **Esegui** accanto al blocco con `2 + 3`. Sotto il blocco deve comparire `[1] 5`. Il simbolo `[1]` identifica la posizione del primo valore stampato.
6. Cambia il 3 in 8. Prima di eseguire di nuovo il blocco, scrivi il risultato che ti aspetti. Dovresti leggere `[1] 10`. Ripristina il 3 per confrontare i risultati con l’HTML.
7. Premi **Esegui tutto** nella scheda del notebook. Il comando nella barra principale può chiamarsi **Esegui notebook**. Il capitolo 00 termina con **8 blocchi eseguiti su 8**.

**Per riprendere il lavoro** scegli **Salva nel progetto**, poi **Gestisci progetto → Backup ZIP**. Conserva una copia con un nome diverso dall’originale. Puoi anche usare **Scarica .Rmd** per il solo documento modificabile, **HTML ↓** per la pagina dei risultati o **Stampa / PDF** per una copia da leggere. Prima di cambiare computer scarica sempre il tuo lavoro.

## Lo stesso capitolo in RStudio

1. Sul computer installa prima [R](https://cran.r-project.org/) e poi [RStudio Desktop](https://posit.co/download/rstudio-desktop/) se mancano.
2. Estrai **tutto** lo [ZIP di Terra 00](Moduli/M01_Terra/Notebook/Terra_M01_00.zip?raw=true) in una cartella nuova. Apri `Scienze_della_Terra.Rproj`. Dalla scheda **Files** apri `00_primi_passi.Rmd`. Negli altri capitoli cerca i due file con le stesse estensioni.
3. Conserva le sottocartelle così come sono. I percorsi del codice partono dalla cartella del progetto. Per i capitoli elencati sotto, installa i pacchetti mancanti nella **Console**.
4. Inizia dal primo blocco attivo. Usa il triangolo verde per un blocco alla volta oppure **Run → Run All** per il documento. Se un blocco è marcato `eval=FALSE`, lascialo da parte a meno che il testo ti chieda di provarlo. Alcuni mostrano errori intenzionali.
5. Salva il file con **File → Save**. Per l’anteprima o la compilazione del documento in RStudio servono anche `rmarkdown` e `knitr`. Puoi installarli una volta dalla Console con `install.packages(c("rmarkdown", "knitr"))`.

**Passare da un ambiente all’altro.** Per trasferire in RStudio un notebook modificato in R Lab, scarica il `.Rmd` e salvalo accanto ai dati nella copia estratta del progetto. Conserva l’originale. In direzione opposta usa **Carica cartella** in R Lab per aprire il documento con i dati modificati. Per ripartire dalla versione del corso, importa sempre lo ZIP originale del capitolo. Una normale ricompressione della cartella può produrre un formato che l’app rifiuta.

## Pacchetti per capitolo

Per **117 capitoli** puoi avviare le analisi senza installare manualmente altri pacchetti. Per i dieci seguenti, in R Lab avvia R e scegli **Pacchetti → Ripristina pacchetti progetto**. Aspetta il completamento, torna al notebook e avvia i blocchi. In RStudio usa la terza colonna se il pacchetto manca.

| Modulo | Capitoli | Comando nella Console di RStudio |
|:--|:--|:--|
| [M01 · Terra](Moduli/M01_Terra/) | 02b, 11 | `install.packages("readxl")` |
| [M09 · Borealis](Moduli/M09_Borealis/) | 08, 09 | `install.packages("tseries")` |
| [M11 · Locus](Moduli/M11_Locus/) | 03, 10 | `install.packages("sf")` |
| [M12 · Tessera](Moduli/M12_Tessera/) | 02, 04, 09, 10 | `install.packages("terra")` |

In [Tellus](Moduli/M02_Tellus/) 01, 03 e 05 e in [Aurora](Moduli/M07_Aurora/) 01, `readxl` è facoltativo per il confronto con Excel. Puoi eseguire gli stessi capitoli sui dati CSV inclusi. In R Lab il primo caricamento può richiedere tempo, soprattutto per `sf` e `terra`. Alcuni notebook scaricano automaticamente anche dipendenze come `knitr`.

## Dall’esperimento in Lab Geo al notebook in R Lab

In [Lab Geo](https://marzione00.github.io/Lab_Geo/) puoi seguire una lezione per tappe e modificare i parametri di un esperimento. In [R Lab](https://marzione00.github.io/R_Lab/) puoi aprire il notebook del corso, esaminare le istruzioni R e ripetere il calcolo con altri valori. Tieni i due siti in schede separate e usa il codice del modulo per orientarti. Per esempio, M07 corrisponde ad **Aurora** in questa repository, anche se nell’atlante compare ancora come *Annula*.

### Prova con Iride, modulo M03, capitolo 03

**Che cosa succede alla media e alla mediana se aumenti soltanto il valore più grande?** Scrivi la tua previsione prima di guardare i risultati.

1. In Lab Geo apri la [tappa 23 di Iride](https://marzione00.github.io/Lab_Geo/#lezione-M03/23) oppure vai direttamente all’esperimento [Media e mediana sotto contaminazione](https://marzione00.github.io/Lab_Geo/#laboratorio/m03-posizione). Puoi ritrovarlo anche nell’[indice degli esperimenti](https://marzione00.github.io/Lab_Geo/#esperimenti).
2. Lascia **Seme casuale** a 17. Imposta **Valore dell’ultima osservazione** a 15 e premi **Esegui in R**. Annota media e mediana. Porta il valore a 100 lasciando fermo il seme. Se il grafico non si aggiorna automaticamente, premi di nuovo **Esegui in R**.
3. Ora apri in R Lab [lo ZIP del capitolo 03 · Centro e dispersione delle misure](Moduli/M03_Iride/Notebook/Iride_M03_03.zip?raw=true) di Iride. Nella parte A esegui il blocco di preparazione, poi **Calcolare il centro a mano**. Per le quattro misure 3, 4, 5 e 100 µm dovresti trovare una media di 28 µm e una mediana di 4,5 µm.
4. Prosegui con **Isolare l’effetto dell’estremo**. Nella tabella confronta le righe in cui il valore finale è 20 e 100. Quale delle due linee rimane orizzontale?

**Come controllare la risposta.** In Lab Geo le misure sono 30. L’aumento della media è quindi `(100 - 15) / 30`, circa 2,83. Nel notebook le misure sono quattro e l’aumento è `(100 - 20) / 4`, cioè 20 µm. In entrambi gli esempi la mediana resta fissa perché i valori centrali non cambiano. I due strumenti usano campioni diversi per far osservare lo stesso fenomeno.

## Come studiare un capitolo

Inizia dalla domanda. Leggi i nomi delle variabili e controlla le unità. Prima di eseguire un blocco prova a descrivere la tabella o il grafico che ti aspetti. Le righe che iniziano con `#` sono commenti. Se un risultato ti sorprende, torna alle righe che preparano i dati e segui le trasformazioni una alla volta.

Nei moduli M03–M06 e M08–M12 ogni capitolo riunisce due esercizi. Le sigle N01–N20 rimandano alle attività originali. Tra le parti A e B trovi **Prima di proseguire**. Prova il comando nella console e poi apri **Controlla il ragionamento**. Nel volume HTML puoi mostrare o nascondere i commenti. Le funzioni del corso sono spiegate in `R/funzioni_notebook.R` nella cartella estratta.

## Studiare offline e trovare gli altri materiali

- **Un modulo alla volta.** Scarica il PDF e lo ZIP del modulo. Estrai lo ZIP accanto al PDF. Apri `00_Indice.html` nel browser. Per Terra usa `00_Inizia_qui.html`, per Aurora `Aurora_M07_00_Indice.html`. In RStudio apri il progetto della cartella principale e scegli un `.Rmd`. Per R Lab usa uno degli ZIP interni in `R_Lab/`.
- **Tutto il corso.** Su GitHub scegli **Code → Download ZIP** o [scarica la repository](https://github.com/marzione00/Geology_INFO_Lectures/archive/refs/heads/main.zip). Estrai l’archivio e apri `Indice.html` accanto a `Moduli/`. Cerca per argomento, codice o pacchetto. Per leggere un capitolo scegli **Leggi HTML**. Per svolgerlo scegli **Scarica ZIP**. L’indice ha bisogno della cartella `Moduli/`, ogni singolo HTML contiene invece tutto il necessario per la lettura.
- **Struttura di un modulo.** In `HTML/` trovi le lezioni, in `Notebook/` i singoli progetti. Il PDF e lo ZIP del modulo completo sono al livello superiore. I moduli M02–M06 includono anche il quaderno degli esercizi. `Sorgenti/LEGGIMI.txt` è utile per ricostruire le slide.
- **Altri percorsi.** I [Complementi](Complementi/) raccolgono T00, M13–M16 e P01–P11. Segui le istruzioni specifiche per gli script R e Python di quei laboratori. Per le attività facoltative sui fogli di calcolo usa Excel. Puoi svolgere tutti i notebook del percorso M01–M12 in R Lab anche senza utilizzare Excel.

## Problemi frequenti

| Cosa vedi | Come procedere |
|:--|:--|
| L’app rifiuta lo ZIP | Scegli lo ZIP nella riga del capitolo. Se hai scaricato il modulo completo, estrailo una volta e cerca lo ZIP interno in `R_Lab/`. Se il browser lo ha estratto da solo, scaricalo di nuovo mantenendolo compresso. |
| Manca un file di dati | Controlla di aver aperto il progetto con tutte le sottocartelle. In R Lab reimporta lo ZIP dopo aver salvato il lavoro. In RStudio riapri il `.Rproj` della cartella corretta. |
| R segnala `object not found` | Riesegui i blocchi di preparazione dall’inizio. All’avvio della parte B esegui anche la sua preparazione. |
| R segnala `there is no package called` | Controlla la connessione e ripristina i pacchetti. In RStudio esegui il comando della [tabella](#pacchetti-per-capitolo). |
| Durante il caricamento di `terra` compare un messaggio su `codetools` | Attendi l’esito del blocco. Se l’app indica che tutti i blocchi sono stati eseguiti, il messaggio è informativo. |
| L’HTML mostra ancora i risultati iniziali | È la copia di riferimento. Per vedere gli effetti delle modifiche riesegui il codice e genera una nuova pagina con **HTML ↓** in R Lab. |

## Verifiche di esecuzione

Anche il notebook guida `Progetto_pioggia.Rmd` è stato eseguito in R Lab e in R locale e compilato in HTML. Il suo conteggio di sette blocchi è separato dai dati dei dodici moduli.

Il 20 dicembre 2026 i 127 ZIP di capitolo sono stati importati ed eseguiti nell’app pubblicata **R Lab 2.3.2** con Chromium. In sessioni isolate, il motore **webR 0.6.0 con R 4.6.0** ha completato i blocchi attivi senza errori o avvisi R. Per il percorso RStudio, gli stessi ZIP sono stati estratti ed eseguiti in sessioni pulite di **R 4.5.0** e ricompilati con **R Markdown 2.29** e **knitr 1.50**. La verifica locale ha riguardato il codice e la compilazione. L’interfaccia grafica di RStudio non è stata provata.

<details>
<summary>Risultati per modulo con gli stessi ZIP nei due ambienti</summary>

| Modulo | Notebook riusciti in entrambi | Blocchi attivi per ambiente | Esempi `eval=FALSE` | Grafici in webR |
|:--|--:|--:|--:|--:|
| [M01 · Terra](Moduli/M01_Terra/) | 17 | 210 | 50 | 18 |
| [M02 · Tellus](Moduli/M02_Tellus/) | 10 | 88 | 0 | 12 |
| [M03 · Iride](Moduli/M03_Iride/) | 10 | 100 | 0 | 26 |
| [M04 · Aurea](Moduli/M04_Aurea/) | 10 | 100 | 0 | 21 |
| [M05 · Pelago](Moduli/M05_Pelago/) | 10 | 100 | 0 | 17 |
| [M06 · Gemina](Moduli/M06_Gemina/) | 10 | 100 | 0 | 11 |
| [M07 · Aurora](Moduli/M07_Aurora/) | 10 | 92 | 0 | 18 |
| [M08 · Polychroma](Moduli/M08_Polychroma/) | 10 | 100 | 0 | 18 |
| [M09 · Borealis](Moduli/M09_Borealis/) | 10 | 100 | 0 | 26 |
| [M10 · Futura](Moduli/M10_Futura/) | 10 | 100 | 0 | 20 |
| [M11 · Locus](Moduli/M11_Locus/) | 10 | 100 | 0 | 20 |
| [M12 · Tessera](Moduli/M12_Tessera/) | 10 | 100 | 0 | 20 |
| **Totale** | **127** | **1.290** | **50** | **227** |

I 50 esempi esclusi sono intenzionali. I test hanno verificato anche le 90 prove brevi da svolgere nella console e i quattro confronti facoltativi con e senza `readxl` nel motore webR. I risultati nell’HTML di riferimento possono differire nella formattazione, nei percorsi locali e nelle ultime cifre decimali.

</details>

[Indice del corso](README.md) · Marzio De Corato · [CC BY-NC-SA 4.0](LICENSE) per i materiali originali del corso. Dati e risorse di terzi mantengono le proprie condizioni.
