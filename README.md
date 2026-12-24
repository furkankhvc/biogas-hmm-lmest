## Latent-state modelling of a full-scale anaerobic digestion plant

R code for the manuscript "Latent-state characterization of a full-scale
multi-reactor anaerobic digestion plant: regime persistence, reactor
heterogeneity and loading-associated transitions"
(F. Kahveci, C. Yozgatlıgil, Z. Oflaz).

## Problem description
Biogas plants are usually monitored with thresholds on single indicators
such as pH or FOS/TAC. These do not show which operating regime a reactor
is in or how likely it is to leave it. We estimate latent operating regimes
for eight parallel reactors in Konya, Türkiye (148 daily observations,
January–May 2021) using three models:

- **HMM:** state-specific regressions of methane content 30 days ahead on
  pH, FOS/TAC and temperature
- **MHMM:** regimes defined jointly by methane and process indicators,
  per reactor and plant-wide
- **LMM:** pooled reactor panel, where ORP, input volume and dry substrate
  affect the initial and transition probabilities

## Variables
A number at the end of a name (1–8) is the reactor number.

| Column | Description | Unit |
|---|---|---|
| no, Date | Row index, observation date | – |
| methane | CH4 content 30 days ahead (response) | % |
| dailymethane | CH4 content on the same day | % |
| fostac1–8 | Volatile organic acids / buffer capacity | – |
| fos_tac_mean | Mean FOS/TAC over reactors | – |
| ph1–8 | pH | – |
| temp1–8 | Reactor temperature | °C |
| oxidationreduction1–8 | Oxidation–reduction potential (ORP) | mV |
| inputvolume1–8 | Material entering the reactor | t |
| drysubstrate1–8 | Dry matter in the input | % |
| brute_power_production, net_power_production | Gross and net power | MWh |
| 30brute_power_production, 30net_power_production | Gross and net power 30 days ahead | MWh |
| process_consumption | Power used by the facility | see note |
| co2, o2, h2s | Biogas composition | %, %, ppm |
| fluid_manure_input, cattle_manure, poultry_manure | Manure inputs | t |
| total_organic_matter, total_water | Organic matter and water amounts | t |
| clean_water, activated_sludge_output | Clean water, activated sludge | t |
| *_ratio | Organic matter and mixture shares | % |

## Requirements
R 4.4.2, depmixS4 1.5-4, LMest 3.2.5

## Data availability
The plant data are confidential and are not included in this repository.
