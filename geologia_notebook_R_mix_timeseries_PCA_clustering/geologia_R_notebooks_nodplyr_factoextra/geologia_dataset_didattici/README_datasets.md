# 20 dataset didattici di geologia/geoscienze (sintetici)
Ogni CSV contiene una colonna temporale (`date` o `timestamp`) e variabili geoscientifiche con correlazioni, stagionalità, trend e rumore.
Suggerimenti rapidi:
- **Destagionalizzazione**: calcola anomalie mensili (media per mese) oppure usa STL/ETS.
- **PCA**: standardizza (z-score) le variabili numeriche e applica PCA; valuta scree plot/varianza spiegata.
- **Regressione**: usa la variabile target indicata nel file (ultima colonna nella maggior parte dei casi).

## Elenco dataset
### dataset_01_idro_bacino_mensile.csv
- **Nome:** Idrologia di bacino (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 240 / 7
- **Uso didattico:** Regressione: prevedere sediment_load_kt; Destagionalizzazione: temp/precip/discharge; PCA: variabili idro-climatiche
- **Note:** Serie 2006-2025 con stagionalità annuale, trend lieve e rumore; alcuni valori mancanti.

### dataset_02_sorgente_carsica_giornaliero.csv
- **Nome:** Sorgente carsica (giornaliero)
- **Frequenza:** daily
- **Righe/Colonne:** 2191 / 8
- **Uso didattico:** Regressione: prevedere spring_discharge_m3s; Destagionalizzazione: air_temp_C/evapotransp_mm; PCA: variabili meteo-idro
- **Note:** Stagionalità annuale e risposta non lineare della portata all'antecedente di pioggia.

### dataset_03_monitoraggio_falda_settimanale.csv
- **Nome:** Monitoraggio falda (settimanale)
- **Frequenza:** weekly
- **Righe/Colonne:** 731 / 5
- **Uso didattico:** Regressione: prevedere gw_level_m; Destagionalizzazione: pumping/recharge; PCA: idro-forzanti
- **Note:** Trend crescente del pompaggio, stagionalità annuale, rumore e valori mancanti.

### dataset_04_morfodinamica_costiera_giornaliero.csv
- **Nome:** Morfodinamica costiera (giornaliero)
- **Frequenza:** daily
- **Righe/Colonne:** 2192 / 8
- **Uso didattico:** Regressione: prevedere shoreline_change_m; Destagionalizzazione: wave_height_m/wind; PCA: condizioni marine-met
- **Note:** Include eventi di tempesta (storm_flag) con impatto impulsivo e deriva lenta.

### dataset_05_frana_spostamento_giornaliero.csv
- **Nome:** Frana: spostamento e fattori scatenanti (giornaliero)
- **Frequenza:** daily
- **Righe/Colonne:** 2191 / 9
- **Uso didattico:** Regressione: prevedere displacement_rate_mmday; Destagionalizzazione: temp/vegetation; PCA: meteo+stato suolo
- **Note:** Presenza di soglia su umidità del suolo; include variabile cumulativa.

### dataset_06_bilancio_massa_glaciale_mensile.csv
- **Nome:** Bilancio di massa glaciale (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 336 / 7
- **Uso didattico:** Regressione: prevedere mass_balance_mmWE; Destagionalizzazione: temperature/precip; PCA: variabili energetiche
- **Note:** Trend di riscaldamento e riduzione albedo; stagionalità forte.

### dataset_07_monitoraggio_vulcanico_settimanale.csv
- **Nome:** Vulcano: gas + sismicità + deformazione (settimanale)
- **Frequenza:** weekly
- **Righe/Colonne:** 835 / 7
- **Uso didattico:** Regressione: prevedere plume_height_km; Destagionalizzazione: rain/gas; PCA: variabili di monitoraggio
- **Note:** Include pulsazioni rare (pulses) implicite nella dinamica; stagionalità meteoclimatica.

### dataset_08_lago_ossigeno_settimanale.csv
- **Nome:** Lago: stratificazione e ossigeno (settimanale)
- **Frequenza:** weekly
- **Righe/Colonne:** 574 / 7
- **Uso didattico:** Regressione: prevedere hypolimnion_DO_mgL; Destagionalizzazione: temperature/chl; PCA: variabili fisico-biogeochimiche
- **Note:** Stagionalità annuale; dinamica DO influenzata da temperatura e produttività (clorofilla).

### dataset_09_delta_subsidenza_mensile.csv
- **Nome:** Delta: subsidenza e forzanti (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 264 / 7
- **Uso didattico:** Regressione: prevedere subsidence_rate_mmmo; Destagionalizzazione: estrazione/Q; PCA: forzanti idro-sedimentarie
- **Note:** Trend di estrazione e livello mare; subsidenza legata a estrazione e apporto sedimentario.

### dataset_10_pozzo_geotermico_giornaliero.csv
- **Nome:** Pozzo geotermico (giornaliero)
- **Frequenza:** daily
- **Righe/Colonne:** 3653 / 7
- **Uso didattico:** Regressione: prevedere enthalpy_kJkg; Destagionalizzazione: ambient_temp_C/reinjection; PCA: parametri operativi
- **Note:** Stagionalità ambientale + dinamica operativa (reiniezione).

### dataset_11_permafrost_strato_attivo_mensile.csv
- **Nome:** Permafrost: spessore strato attivo (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 312 / 7
- **Uso didattico:** Regressione: prevedere active_layer_thickness_cm; Destagionalizzazione: temperature/snow; PCA: variabili termo-idrologiche
- **Note:** Trend di riscaldamento e aumento dello strato attivo; stagionalità forte.

### dataset_12_isola_calore_urbana_orario.csv
- **Nome:** Isola di calore urbana (orario)
- **Frequenza:** hourly
- **Righe/Colonne:** 17520 / 8
- **Uso didattico:** Regressione: prevedere UHI_intensity_C; Destagionalizzazione: rimuovere ciclo giornaliero e annuale; PCA: meteo + temperature
- **Note:** Doppia stagionalità (diurna+annuale); utile per STL con periodi 24 e 24*365.

### dataset_13_geochimica_suolo_multisito_mensile.csv
- **Nome:** Geochimica del suolo multi-sito (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 2880 / 14
- **Uso didattico:** Regressione: prevedere contamination_index; Destagionalizzazione: variabili influenzate dall'umidità; PCA: metalli+proprietà suolo
- **Note:** 40 siti con lat/lon e differenze di background; stagionalità mediata da umidità del suolo.

### dataset_14_polveri_siccita_mensile.csv
- **Nome:** Polveri atmosferiche e siccità (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 300 / 7
- **Uso didattico:** Regressione: prevedere PM10_ugm3; Destagionalizzazione: vento/precip/veg; PCA: clima-siccità-polveri
- **Note:** Trend lento verso condizioni più secche; stagionalità annuale.

### dataset_15_sismicita_indotta_giornaliero.csv
- **Nome:** Sismicità indotta e fluidi (giornaliero)
- **Frequenza:** daily
- **Righe/Colonne:** 5844 / 8
- **Uso didattico:** Regressione: prevedere max_magnitude; Destagionalizzazione: injection_rate_norm; PCA: metriche sismiche
- **Note:** Conteggi Poisson (discreti), variabilità multi-annuale e lieve stagionalità.

### dataset_16_invasi_sedimentazione_mensile.csv
- **Nome:** Invasi: sedimentazione e perdita capacità (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 372 / 7
- **Uso didattico:** Regressione: prevedere sediment_influx_Mt; Destagionalizzazione: inflow; PCA: forzanti bacino-uso suolo
- **Note:** Include componente impulsiva (storm_index) e cumulativa (capacity_loss).

### dataset_17_grotta_dripwater_mensile.csv
- **Nome:** Grotta carbonatica: dripwater e crescita speleotema (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 216 / 8
- **Uso didattico:** Regressione: prevedere stalagmite_growth_mmmo; Destagionalizzazione: rain/temp/CO2; PCA: geochimica+idrologia
- **Note:** Stagionalità annuale e legami fisico-chimici semplificati.

### dataset_18_intrusione_salina_settimanale.csv
- **Nome:** Intrusione salina in falda costiera (settimanale)
- **Frequenza:** weekly
- **Righe/Colonne:** 783 / 6
- **Uso didattico:** Regressione: prevedere salinity_gL; Destagionalizzazione: sea_level/pumping; PCA: variabili idro-costiere
- **Note:** Trend del livello mare e risposta non lineare alla diminuzione del carico idraulico.

### dataset_19_erosione_versante_mensile.csv
- **Nome:** Versante: runoff ed erosione (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 252 / 7
- **Uso didattico:** Regressione: prevedere erosion_tha_mo; Destagionalizzazione: pioggia/vegetazione; PCA: controlli idro-vegetazionali
- **Note:** Stagionalità legata a pioggia e copertura vegetale.

### dataset_20_chimica_carbonatica_marina_mensile.csv
- **Nome:** Chimica carbonatica marina (mensile)
- **Frequenza:** monthly
- **Righe/Colonne:** 432 / 8
- **Uso didattico:** Regressione: prevedere carbonate_calcification_rate; Destagionalizzazione: SST/pCO2; PCA: variabili oceanografiche
- **Note:** Trend di aumento pCO2 (acidificazione) e doppia influenza stagionale su pH e saturazione.

