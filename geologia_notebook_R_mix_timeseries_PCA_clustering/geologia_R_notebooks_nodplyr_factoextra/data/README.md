# README - cartella data
Questi file CSV contengono **dataset sintetici** (didattici) di geologia/geoscienze: sono progettati per esercizi su **regressione**, **PCA** e **destagionalizzazione**.

## Nota importante
- I dati **non** provengono da misure reali: riproducono pattern realistici (stagionalità, trend, correlazioni, rumore, qualche valore mancante).
- Le unità sono indicate direttamente nei nomi delle colonne (es. `_C`, `_mm`, `_m3s`, `_mgL`).

## Convenzioni sui nomi delle colonne
| Pattern/Colonna | Significato |
|---|---|
| `date` | Data (YYYY-MM-DD). Nei dataset mensili è l'inizio mese; nei settimanali è la fine settimana. |
| `timestamp` | Timestamp orario (YYYY-MM-DD HH:MM:SS). |
| `site_id` | Identificativo del sito (dataset multi-sito). |
| `lat / lon` | Coordinate (gradi). |
| `..._C` | Temperatura (°C). |
| `..._mm` | Precipitazione/ricarica/runoff in mm. |
| `..._m3s` | Portata (m³/s). |
| `..._pct` | Percentuale (%). |
| `..._frac` | Frazione 0–1. |
| `..._mgL` | Concentrazione in mg/L. |
| `..._mgkg / ..._gkg` | Concentrazione nel suolo (mg/kg o g/kg). |

## Elenco file e descrizione colonne
### dataset_01_idro_bacino_mensile.csv
- **Nome:** Idrologia di bacino (mensile)
- **Frequenza:** monthly
- **Copertura:** 2006-01-01 → 2025-12-01
- **Note:** Serie 2006-2025 con stagionalità annuale, trend lieve e rumore; alcuni valori mancanti.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `temp_C`: Temperatura media (°C).
  - `precip_mm`: Precipitazione mensile (mm).
  - `snowpack_mmWE`: Snowpack equivalente in acqua (mm w.e.).
  - `discharge_m3s`: Portata media del fiume (m³/s).
  - `nitrate_mgL`: Nitrati (mg/L).
  - `sediment_load_kt`: Carico di sedimenti trasportati (kt) — **target**.

### dataset_02_sorgente_carsica_giornaliero.csv
- **Nome:** Sorgente carsica (giornaliero)
- **Frequenza:** daily
- **Copertura:** 2018-01-01 → 2023-12-31
- **Note:** Stagionalità annuale e risposta non lineare della portata all'antecedente di pioggia.
- **Colonne:**
  - `date`: Data.
  - `air_temp_C`: Temperatura dell'aria (°C).
  - `precip_mm`: Precipitazione giornaliera (mm).
  - `antecedent_rain_index`: Indice di pioggia antecedente (EWMA; risposta lenta del sistema).
  - `evapotransp_mm`: Evapotraspirazione stimata (mm).
  - `gw_level_m`: Livello piezometrico proxy (m).
  - `conductivity_uScm`: Conducibilità elettrica (µS/cm).
  - `spring_discharge_m3s`: Portata della sorgente (m³/s) — **target**.

### dataset_03_monitoraggio_falda_settimanale.csv
- **Nome:** Monitoraggio falda (settimanale)
- **Frequenza:** weekly
- **Copertura:** 2012-01-01 → 2025-12-28
- **Note:** Trend crescente del pompaggio, stagionalità annuale, rumore e valori mancanti.
- **Colonne:**
  - `date`: Data (fine settimana).
  - `recharge_mm`: Ricarica (mm).
  - `pumping_Mm3`: Emungimento (Mm³/settimana).
  - `river_stage_m`: Livello idrometrico del fiume (m).
  - `gw_level_m`: Livello di falda (m) — **target**.

### dataset_04_morfodinamica_costiera_giornaliero.csv
- **Nome:** Morfodinamica costiera (giornaliero)
- **Frequenza:** daily
- **Copertura:** 2016-01-01 → 2021-12-31
- **Note:** Include eventi di tempesta (storm_flag) con impatto impulsivo e deriva lenta.
- **Colonne:**
  - `date`: Data.
  - `wave_height_m`: Altezza significativa d'onda (m).
  - `wave_period_s`: Periodo d'onda (s).
  - `wind_speed_ms`: Velocità del vento (m/s).
  - `tide_index`: Indice di marea (proxy).
  - `storm_flag`: Indicatore evento di tempesta (0/1).
  - `shoreline_position_m`: Posizione cumulativa della linea di riva (m).
  - `shoreline_change_m`: Variazione giornaliera linea di riva (m) — **target**.

### dataset_05_frana_spostamento_giornaliero.csv
- **Nome:** Frana: spostamento e fattori scatenanti (giornaliero)
- **Frequenza:** daily
- **Copertura:** 2017-01-01 → 2022-12-31
- **Note:** Presenza di soglia su umidità del suolo; include variabile cumulativa.
- **Colonne:**
  - `date`: Data.
  - `air_temp_C`: Temperatura dell'aria (°C).
  - `rain_24h_mm`: Pioggia nelle 24h (mm).
  - `rain_72h_mm`: Pioggia cumulata 72h (mm).
  - `soil_moisture_frac`: Umidità del suolo (frazione 0–1).
  - `freeze_thaw_event`: Evento gelo-disgelo (0/1).
  - `vegetation_index`: Indice di vegetazione (0–1).
  - `displacement_rate_mmday`: Velocità di spostamento (mm/giorno) — **target**.
  - `cumulative_displacement_mm`: Spostamento cumulativo (mm).

### dataset_06_bilancio_massa_glaciale_mensile.csv
- **Nome:** Bilancio di massa glaciale (mensile)
- **Frequenza:** monthly
- **Copertura:** 1998-01-01 → 2025-12-01
- **Note:** Trend di riscaldamento e riduzione albedo; stagionalità forte.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `air_temp_C`: Temperatura dell'aria (°C).
  - `snow_precip_mm`: Precipitazione nevosa (mm).
  - `albedo`: Albedo superficiale (0–1).
  - `positive_degree_days`: Gradi-giorno positivi (proxy energia fusione).
  - `melt_index`: Indice di fusione (proxy).
  - `mass_balance_mmWE`: Bilancio di massa (mm w.e.) — **target**.

### dataset_07_monitoraggio_vulcanico_settimanale.csv
- **Nome:** Vulcano: gas + sismicità + deformazione (settimanale)
- **Frequenza:** weekly
- **Copertura:** 2010-01-03 → 2025-12-28
- **Note:** Include pulsazioni rare (pulses) implicite nella dinamica; stagionalità meteoclimatica.
- **Colonne:**
  - `date`: Data (fine settimana).
  - `SO2_flux_tpd`: Flusso SO₂ (t/giorno).
  - `CO2_flux_tpd`: Flusso CO₂ (t/giorno).
  - `seismic_RS`: Indice sismico (RS; proxy energia/attività).
  - `tilt_urad`: Tilt/inclinazione (µrad).
  - `rain_mm`: Pioggia (mm).
  - `plume_height_km`: Altezza plume (km) — **target**.

### dataset_08_lago_ossigeno_settimanale.csv
- **Nome:** Lago: stratificazione e ossigeno (settimanale)
- **Frequenza:** weekly
- **Copertura:** 2014-01-05 → 2024-12-29
- **Note:** Stagionalità annuale; dinamica DO influenzata da temperatura e produttività (clorofilla).
- **Colonne:**
  - `date`: Data (fine settimana).
  - `air_temp_C`: Temperatura dell'aria (°C).
  - `surface_temp_C`: Temperatura superficiale lago (°C).
  - `wind_speed_ms`: Vento (m/s).
  - `inflow_m3s`: Afflusso (m³/s).
  - `chlorophyll_ugL`: Clorofilla (µg/L; proxy produttività).
  - `hypolimnion_DO_mgL`: Ossigeno disciolto ipolimnio (mg/L) — **target**.

### dataset_09_delta_subsidenza_mensile.csv
- **Nome:** Delta: subsidenza e forzanti (mensile)
- **Frequenza:** monthly
- **Copertura:** 2004-01-01 → 2025-12-01
- **Note:** Trend di estrazione e livello mare; subsidenza legata a estrazione e apporto sedimentario.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `gw_extraction_Mm3`: Estrazione di acque sotterranee (Mm³).
  - `river_discharge_m3s`: Portata fluviale (m³/s).
  - `sediment_supply_Mt`: Apporto sedimentario (Mt).
  - `relative_sea_level_m`: Livello mare relativo (m).
  - `subsidence_rate_mmmo`: Tasso di subsidenza (mm/mese) — **target**.
  - `cumulative_subsidence_mm`: Subsidenza cumulativa (mm).

### dataset_10_pozzo_geotermico_giornaliero.csv
- **Nome:** Pozzo geotermico (giornaliero)
- **Frequenza:** daily
- **Copertura:** 2015-01-01 → 2024-12-31
- **Note:** Stagionalità ambientale + dinamica operativa (reiniezione).
- **Colonne:**
  - `date`: Data.
  - `ambient_temp_C`: Temperatura ambiente (°C).
  - `reinjection_m3h`: Portata reiniezione (m³/h).
  - `flow_rate_m3h`: Portata di produzione (m³/h).
  - `wellhead_temp_C`: Temperatura testa pozzo (°C).
  - `wellhead_pressure_bar`: Pressione testa pozzo (bar).
  - `enthalpy_kJkg`: Entalpia (kJ/kg) — **target**.

### dataset_11_permafrost_strato_attivo_mensile.csv
- **Nome:** Permafrost: spessore strato attivo (mensile)
- **Frequenza:** monthly
- **Copertura:** 2000-01-01 → 2025-12-01
- **Note:** Trend di riscaldamento e aumento dello strato attivo; stagionalità forte.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `air_temp_C`: Temperatura aria (°C).
  - `snow_depth_cm`: Spessore neve (cm).
  - `ground_temp_C`: Temperatura al suolo (°C).
  - `soil_moisture_frac`: Umidità suolo (0–1).
  - `ndvi`: NDVI (0–1).
  - `active_layer_thickness_cm`: Spessore strato attivo (cm) — **target**.

### dataset_12_isola_calore_urbana_orario.csv
- **Nome:** Isola di calore urbana (orario)
- **Frequenza:** hourly
- **Copertura:** 2022-01-01 → 2023-12-31
- **Note:** Doppia stagionalità (diurna+annuale); utile per STL con periodi 24 e 24*365.
- **Colonne:**
  - `timestamp`: Timestamp orario.
  - `temp_rural_C`: Temperatura rurale (°C).
  - `temp_urban_C`: Temperatura urbana (°C).
  - `relative_humidity_pct`: Umidità relativa (%).
  - `wind_speed_ms`: Vento (m/s).
  - `cloud_fraction`: Copertura nuvolosa (0–1).
  - `night_flag`: Indicatore notte (0/1).
  - `UHI_intensity_C`: Intensità UHI (°C) — **target**.

### dataset_13_geochimica_suolo_multisito_mensile.csv
- **Nome:** Geochimica del suolo multi-sito (mensile)
- **Frequenza:** monthly
- **Copertura:** 2019-01-01 → 2024-12-01
- **Note:** 40 siti con lat/lon e differenze di background; stagionalità mediata da umidità del suolo.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `site_id`: ID sito campionamento.
  - `lat`: Latitudine (°).
  - `lon`: Longitudine (°).
  - `soil_moisture_frac`: Umidità suolo (0–1).
  - `pH`: pH del suolo.
  - `organic_matter_pct`: Sostanza organica (%).
  - `clay_pct`: Argilla (%).
  - `Fe_gkg`: Ferro (g/kg).
  - `Mn_gkg`: Manganese (g/kg).
  - `Zn_mgkg`: Zinco (mg/kg).
  - `Pb_mgkg`: Piombo (mg/kg).
  - `As_mgkg`: Arsenico (mg/kg).
  - `contamination_index`: Indice continuo di contaminazione — **target**.

### dataset_14_polveri_siccita_mensile.csv
- **Nome:** Polveri atmosferiche e siccità (mensile)
- **Frequenza:** monthly
- **Copertura:** 2001-01-01 → 2025-12-01
- **Note:** Trend lento verso condizioni più secche; stagionalità annuale.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `wind_speed_ms`: Vento (m/s).
  - `precip_mm`: Precipitazione (mm).
  - `drought_index`: Indice di siccità (adimensionale).
  - `vegetation_index`: Indice vegetazione (0–1).
  - `dust_AOD`: Aerosol Optical Depth (proxy polveri).
  - `PM10_ugm3`: PM10 (µg/m³) — **target**.

### dataset_15_sismicita_indotta_giornaliero.csv
- **Nome:** Sismicità indotta e fluidi (giornaliero)
- **Frequenza:** daily
- **Copertura:** 2009-01-01 → 2024-12-31
- **Note:** Conteggi Poisson (discreti), variabilità multi-annuale e lieve stagionalità.
- **Colonne:**
  - `date`: Data.
  - `injection_rate_norm`: Tasso di iniezione normalizzato (adimensionale).
  - `stress_proxy`: Proxy dello stress (adimensionale).
  - `b_value`: b-value Gutenberg–Richter (adimensionale).
  - `eq_count`: Numero eventi sismici (conteggio).
  - `avg_magnitude`: Magnitudo media (scala locale).
  - `released_energy_arbitrary`: Energia rilasciata (unità arbitrarie).
  - `max_magnitude`: Magnitudo massima giornaliera — **target**.

### dataset_16_invasi_sedimentazione_mensile.csv
- **Nome:** Invasi: sedimentazione e perdita capacità (mensile)
- **Frequenza:** monthly
- **Copertura:** 1995-01-01 → 2025-12-01
- **Note:** Include componente impulsiva (storm_index) e cumulativa (capacity_loss).
- **Colonne:**
  - `date`: Data (inizio mese).
  - `reservoir_inflow_m3s`: Afflusso in invaso (m³/s).
  - `agriculture_fraction`: Frazione area agricola nel bacino (0–1).
  - `storm_index`: Indice di eventi estremi (proxy).
  - `turbidity_NTU`: Torbidità (NTU).
  - `sediment_influx_Mt`: Ingresso sedimenti (Mt/mese) — **target**.
  - `cumulative_capacity_loss_frac`: Perdita capacità cumulata (frazione).

### dataset_17_grotta_dripwater_mensile.csv
- **Nome:** Grotta carbonatica: dripwater e crescita speleotema (mensile)
- **Frequenza:** monthly
- **Copertura:** 2008-01-01 → 2025-12-01
- **Note:** Stagionalità annuale e legami fisico-chimici semplificati.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `rain_mm`: Precipitazione (mm).
  - `air_temp_C`: Temperatura aria (°C).
  - `soil_CO2_ppm`: CO₂ nel suolo (ppm).
  - `drip_rate_Lh`: Gocciolamento (L/h).
  - `Ca_mgL`: Calcio (mg/L).
  - `d13C_permille`: δ13C (‰).
  - `stalagmite_growth_mmmo`: Crescita speleotema (mm/mese) — **target**.

### dataset_18_intrusione_salina_settimanale.csv
- **Nome:** Intrusione salina in falda costiera (settimanale)
- **Frequenza:** weekly
- **Copertura:** 2011-01-02 → 2025-12-28
- **Note:** Trend del livello mare e risposta non lineare alla diminuzione del carico idraulico.
- **Colonne:**
  - `date`: Data (fine settimana).
  - `sea_level_m`: Livello del mare (m).
  - `pumping_Mm3`: Emungimento (Mm³).
  - `recharge_mm`: Ricarica (mm).
  - `freshwater_head_m`: Carico idraulico acqua dolce (m).
  - `salinity_gL`: Salinità (g/L) — **target**.

### dataset_19_erosione_versante_mensile.csv
- **Nome:** Versante: runoff ed erosione (mensile)
- **Frequenza:** monthly
- **Copertura:** 2005-01-01 → 2025-12-01
- **Note:** Stagionalità legata a pioggia e copertura vegetale.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `rain_mm`: Precipitazione (mm).
  - `rain_intensity_mmhr`: Intensità media evento (mm/h).
  - `vegetation_cover_frac`: Copertura vegetale (0–1).
  - `soil_erodibility_index`: Erodibilità del suolo (indice).
  - `runoff_mm`: Runoff (mm).
  - `erosion_tha_mo`: Erosione (t/ha/mese) — **target**.

### dataset_20_chimica_carbonatica_marina_mensile.csv
- **Nome:** Chimica carbonatica marina (mensile)
- **Frequenza:** monthly
- **Copertura:** 1990-01-01 → 2025-12-01
- **Note:** Trend di aumento pCO2 (acidificazione) e doppia influenza stagionale su pH e saturazione.
- **Colonne:**
  - `date`: Data (inizio mese).
  - `SST_C`: Sea Surface Temperature (°C).
  - `salinity_PSU`: Salinità (PSU).
  - `alkalinity_umolkg`: Alcalinità totale (µmol/kg).
  - `pCO2_uatm`: pCO₂ (µatm).
  - `pH_total`: pH totale.
  - `aragonite_saturation`: Saturazione aragonite (Ω).
  - `carbonate_calcification_rate`: Tasso di calcificazione carbonatica — **target**.


### dataset_21_fossili_morfometria.csv
- **Nome:** Fossili: morfometria e isotopi (cross-sectional)
- **Frequenza:** cross-sectional
- **Note:** Misure morfometriche + isotopi per clustering di forme/taxa. Ideale per PCA/HCPC/k-means e valutazione rispetto a taxon.
- **Colonne:**
  - `specimen_id`: ID del campione/specimen.
  - `taxon`: Taxon/forma (ground truth **solo** per verificare i cluster; NON usare in PCA).
  - `length_mm`: Lunghezza massima (mm).
  - `width_mm`: Larghezza massima (mm).
  - `thickness_mm`: Spessore (mm).
  - `curvature_deg`: Curvatura (gradi; proxy del grado di avvolgimento/curvatura).
  - `rib_density_percm`: Densità di costolature (numero per cm).
  - `pore_density_percm2`: Densità di pori (per cm²).
  - `d13C_permille`: δ13C (‰) — proxy geochimico/ambientale.
  - `d18O_permille`: δ18O (‰) — proxy paleotemperatura/salinità.
  - `aspect_ratio`: Indice forma = width/length.
  - `stoutness`: Indice robustezza = thickness/length.


### dataset_22_geochimica_ossidi_magmatici.csv
- **Nome:** Geochimica magmatica: ossidi maggiori (cross-sectional)
- **Frequenza:** cross-sectional
- **Note:** Composizioni in ossidi (closure ~100%) per distinguere classi litologiche; esercizi su PCA + clustering.
- **Colonne:**
  - `sample_id`: ID campione.
  - `rock_class`: Classe litologica (ground truth per controllo; NON usare in PCA).
  - `SiO2_wt`: SiO₂ (% peso).
  - `Al2O3_wt`: Al₂O₃ (% peso).
  - `FeO_wt`: FeO totale (% peso).
  - `MgO_wt`: MgO (% peso).
  - `CaO_wt`: CaO (% peso).
  - `Na2O_wt`: Na₂O (% peso).
  - `K2O_wt`: K₂O (% peso).
  - `TiO2_wt`: TiO₂ (% peso).
  - `MnO_wt`: MnO (% peso).
  - `P2O5_wt`: P₂O₅ (% peso).
  - `LOI_wt`: Loss On Ignition (% peso) — proxy volatili/alterazione.


### dataset_23_microfossili_abbondanze.csv
- **Nome:** Microfossili: abbondanze relative e ambiente (cross-sectional)
- **Frequenza:** cross-sectional
- **Note:** Composizioni (frazioni) di specie microfossili + covariate; PCA dopo trasformazione CLR + clustering.
- **Colonne:**
  - `sample_id`: ID campione.
  - `environment`: Tipo ambiente (ground truth per verifica; NON usare in PCA).
  - `rel_sp_01`: Abbondanza relativa specie 01 (frazione 0–1).
  - `rel_sp_02`: Abbondanza relativa specie 02 (frazione 0–1).
  - `rel_sp_03`: Abbondanza relativa specie 03 (frazione 0–1).
  - `rel_sp_04`: Abbondanza relativa specie 04 (frazione 0–1).
  - `rel_sp_05`: Abbondanza relativa specie 05 (frazione 0–1).
  - `rel_sp_06`: Abbondanza relativa specie 06 (frazione 0–1).
  - `rel_sp_07`: Abbondanza relativa specie 07 (frazione 0–1).
  - `rel_sp_08`: Abbondanza relativa specie 08 (frazione 0–1).
  - `rel_sp_09`: Abbondanza relativa specie 09 (frazione 0–1).
  - `rel_sp_10`: Abbondanza relativa specie 10 (frazione 0–1).
  - `SST_C`: Sea Surface Temperature sintetica (°C).
  - `nutrient_index`: Indice nutrienti (adimensionale).

