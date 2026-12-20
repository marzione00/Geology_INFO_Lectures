# Complementi di informatica per la geologia

Il percorso introduttivo T00 propone gli stessi problemi in R e Python. I moduli M13–M16 approfondiscono cronologie, estremi, riproducibilità e classificazione. Gli undici progetti P01–P11 applicano questi metodi a dati storici e simulati.

[Indice del corso](../README.md) · [Programma UniMi](../PROGRAMMA.md) · [Preparare la discussione](../Progetto/)

Per esercitarti sul progetto puoi partire da **M15** e **P10** per la riproducibilità o scegliere un esempio pertinente ai tuoi dati. Per un notebook pronto da importare in R Lab o aprire in RStudio, prova [l’esempio sulla pioggia](../Progetto/).

Per leggere le lezioni basta aprire i PDF. Per scegliere uno dei 100 esercizi in R o dei 20 in Python, scarica la cartella e apri l’[indice dei laboratori](Laboratori/Indice.html) nel browser. Su GitHub puoi consultare direttamente il [catalogo degli esercizi](Laboratori/catalogo.csv).

| Unità | Presentazione | Pagine | Sorgente | Laboratorio |
|---|---|---:|---|---|
| T00 | [Dal codice al calcolo scientifico](PDF/T00_Dal_codice_al_calcolo_scientifico.pdf) | 33 | [TeX](LaTeX/T00_Dal_codice_al_calcolo_scientifico.tex) | [R](Laboratori/R/T00/) · [Python](Laboratori/Python/T00/) |
| M13 | [Cronologie e archivi sedimentari](PDF/M13_Cronologie_e_archivi_sedimentari.pdf) | 30 | [TeX](LaTeX/M13_Cronologie_e_archivi_sedimentari.tex) | [R](Laboratori/R/M13/) |
| M14 | [Estremi, pericolosità e rischio](PDF/M14_Estremi_pericolosita_e_rischio.pdf) | 31 | [TeX](LaTeX/M14_Estremi_pericolosita_e_rischio.tex) | [R](Laboratori/R/M14/) |
| M15 | [Riproducibilità e progetto di analisi](PDF/M15_Riproducibilita_e_progetto_di_analisi.pdf) | 27 | [TeX](LaTeX/M15_Riproducibilita_e_progetto_di_analisi.tex) | [R](Laboratori/R/M15/) |
| M16 | [Classificazione e validazione](PDF/M16_Classificazione_e_validazione.pdf) | 29 | [TeX](LaTeX/M16_Classificazione_e_validazione.tex) | [R](Laboratori/R/M16/) |
| P01 | [Geometria dei pori e permeabilità](PDF/P01_Geometria_dei_pori_e_permeabilita.pdf) | 21 | [TeX](LaTeX/P01_Geometria_dei_pori_e_permeabilita.tex) | [R](Laboratori/R/P01/) |
| P02 | [Foraminiferi, coppe e campagne](PDF/P02_Foraminiferi_coppe_e_campagne.pdf) | 22 | [TeX](LaTeX/P02_Foraminiferi_coppe_e_campagne.tex) | [R](Laboratori/R/P02/) |
| P03 | [Il Nilo: livelli e dipendenza temporale](PDF/P03_Il_Nilo_livelli_e_dipendenza_temporale.pdf) | 21 | [TeX](LaTeX/P03_Il_Nilo_livelli_e_dipendenza_temporale.tex) | [R](Laboratori/R/P03/) |
| P04 | [Un geyser: associazione e previsione](PDF/P04_Un_geyser_associazione_e_previsione.pdf) | 21 | [TeX](LaTeX/P04_Un_geyser_associazione_e_previsione.tex) | [R](Laboratori/R/P04/) |
| P05 | [CO₂: tendenza e calendario stagionale](PDF/P05_CO2_tendenza_e_calendario_stagionale.pdf) | 22 | [TeX](LaTeX/P05_CO2_tendenza_e_calendario_stagionale.tex) | [R](Laboratori/R/P05/) |
| P06 | [Dai campioni alla validazione spaziale](PDF/P06_Dai_campioni_alla_validazione_spaziale.pdf) | 17 | [TeX](LaTeX/P06_Dai_campioni_alla_validazione_spaziale.tex) | [R](Laboratori/R/P06/) |
| P07 | [Terreno, pendenze e sintesi territoriali](PDF/P07_Terreno_pendenze_e_sintesi_territoriali.pdf) | 17 | [TeX](LaTeX/P07_Terreno_pendenze_e_sintesi_territoriali.tex) | [R](Laboratori/R/P07/) |
| P08 | [Collocare nel tempo il massimo di un proxy](PDF/P08_Collocare_nel_tempo_il_massimo_di_un_proxy.pdf) | 18 | [TeX](LaTeX/P08_Collocare_nel_tempo_il_massimo_di_un_proxy.tex) | [R](Laboratori/R/P08/) |
| P09 | [Un livello raro e la sua incertezza](PDF/P09_Un_livello_raro_e_la_sua_incertezza.pdf) | 16 | [TeX](LaTeX/P09_Un_livello_raro_e_la_sua_incertezza.tex) | [R](Laboratori/R/P09/) |
| P10 | [Un’analisi ricostruibile e verificabile](PDF/P10_Un_analisi_ricostruibile_e_verificabile.pdf) | 16 | [TeX](LaTeX/P10_Un_analisi_ricostruibile_e_verificabile.tex) | [R](Laboratori/R/P10/) |
| P11 | [Classificare nuove stazioni sintetiche](PDF/P11_Classificare_nuove_stazioni_sintetiche.pdf) | 17 | [TeX](LaTeX/P11_Classificare_nuove_stazioni_sintetiche.tex) | [R](Laboratori/R/P11/) |

## Eseguire i laboratori

Esegui tutti i comandi da `Complementi/`, la radice di questo pacchetto. Per provare T00 in Python, usa un ambiente virtuale e installa le [dipendenze](Laboratori/Python/requirements.txt).

```bash
python -m pip install -r Laboratori/Python/requirements.txt
python Laboratori/Python/T00/T00_N01.py
python Laboratori/esegui.py python T00
```

Per R puoi aprire [Corso_Geologia.Rproj](Laboratori/R/Corso_Geologia.Rproj) in RStudio. Da terminale, il primo comando installa i pacchetti mancanti da CRAN. Il secondo controlla le dipendenze, il supporto Cairo per i grafici e Git per P10. I successivi avviano gli esercizi di M13 e ricostruiscono le figure e gli esempi di P01.

```bash
Rscript Laboratori/R/00_installazione.R
Rscript Laboratori/R/controlla_ambiente.R
python Laboratori/esegui.py esercizi M13
python Laboratori/esegui.py estratti P01
```

L’opzione `estratti` esegue prima `Figure.R` perché alcuni esempi leggono i risultati dei calcoli precedenti. Usa `figure` per ricreare solo i grafici e `tutto` per eseguire tutte le attività delle unità scelte. Senza codici di unità il programma seleziona l’intero catalogo. I risultati e i registri di esecuzione si trovano in `risultati/` sotto la cartella del linguaggio. La rigenerazione dei grafici aggiorna i PDF delle figure in `LaTeX/Risorse/Figure/`.

## Ricompilare le presentazioni

Il [catalogo delle presentazioni](LaTeX/catalogo.json) associa ogni file TeX al relativo PDF. Servono Python 3 e XeLaTeX con Beamer, Babel italiano, Latin Modern, fontspec, amsmath, amssymb, booktabs, array, tabularx, graphicx, TikZ, listings e bookmark. Le figure sono già incluse. Il [compilatore](LaTeX/compila.py) esegue due passaggi in una cartella temporanea e aggiorna i PDF selezionati dopo i controlli di impaginazione.

```bash
python LaTeX/compila.py T00 M13 P01
python LaTeX/compila.py --tutto
```

## Dati, fonti e crediti

Le [simulazioni didattiche](Laboratori/R/dati/PROVENIENZA_V3.json) comprendono coordinate fittizie e scenari cronologici. Per i progetti consulta il [dizionario dei dati](Laboratori/R/dati/progetti/DIZIONARIO.md) e le [fonti e condizioni di riuso](Laboratori/R/dati/progetti/PROVENIENZA.json). Il file dei campioni di T00 è disponibile in entrambe le cartelle dei linguaggi per consentirne l’esecuzione indipendente.

I dati sui foraminiferi derivano da [Mikis et al. (2019), PANGAEA](https://doi.org/10.1594/PANGAEA.902776) e sono distribuiti con licenza [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Per gli altri dati si conservano le condizioni delle rispettive distribuzioni e i crediti a BP Research e Ronit Katz (rocce), Cobb, Durbin e Koopman (Nilo), W. Härdle (geyser), Keeling e Whorf, CDIAC (CO₂). I caratteri [Nimbus Sans](LaTeX/Risorse/Font/LICENZA_Nimbus.txt) e [Latin Modern Mono](LaTeX/Risorse/Font/LICENZA_LatinModern.txt) mantengono le proprie licenze.

Materiali didattici originali di Marzio De Corato, [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Vedi anche le [fonti bibliografiche per unità](LaTeX/Risorse/Fonti_bibliografiche.json) e la [versione precedente al riordino](https://github.com/marzione00/Geology_INFO_Lectures/tree/archivio/prima-del-riordino-2026-12).
