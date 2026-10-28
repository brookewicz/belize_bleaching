# Belize Bleaching 
- analysis of bleaching data from 2023 heatwave of belize coral populations
- raw data comes from https://github.com/sagw/SCTLD_samples 

## File Directory:
### [Data](https://github.com/brookewicz/belize_bleaching/tree/main/data)
last updated: May 19, 2026
#### Survey
- *condition_clean*: conditions part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
- *demo_clean*: demographics part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
    - both exported from [*survey_cleanup*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/survey_cleanup.ipynb)
- *combined_summary* - (all and immune sites only) combined and cleaned survey data -> use further in analysis
    - 'demo_count' col is total counts per row, all other numeric cols are condition counts per row
    - exported from [*survey_cleanup*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/survey_cleanup.ipynb), input for most survey scripts incl [*cbc_survey*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/cbc_survey.ipynb)
- *date_percents_long.csv*: survey summarized into total bleaching, paling, disease prevalence for each month year 
    - exported from [*CRWtemp_plots*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/CRWtemp_plots.ipynb)
- *survey_tempsummary.csv*: combined survey and monthly sst & dhw data 
    - exported from [*CRWtemp_plots*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/CRWtemp_plots.ipynb)
#### Temp
##### input
- */logger*: raw env_logger data from each site. (T5 was lost so temp data comes from HOBO DO logger)
    - input for [*temp_logger_data*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/temp_logger_data.ipynb)
- *ct5km_climatology_v3.1.nc*: used to extract historical MMM 
    - input for [*extract_mmm*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/extract_mmm.ipynb)
##### output
- *coords_t1_t6*: 
    - exported from [*dhw-sst-downloads*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/dhw-sst-downloads.ipynb), input for [*extract_mmm*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/extract_mmm.ipynb)
- *logger_raw*: all raw logger data combined (all dates and sites)
    - exported from [*temp_logger_data*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/temp_logger_data.ipynb)
- *logger_cleaned*: after logger data was combined, abnormalities and data error were removed to make this clean version
    - exported from [*data_analysis/logger_data*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/logger_data.ipynb)
- *logger_summary*: logger data summarised: monthly mean, median, range for each site 
    - exported from [*temp_logger_data*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/temp_logger_data.ipynb)
- *daily_summary_logger*: logger data summarised: daily mean, median, range for each site 
    - exported from [*temp_logger_data*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/temp_logger_data.ipynb)
- *dhw* - downloaded NOAA CRW DHW data for all sites 2019-sep 2025 (to match when we have logger data) 
    - exported from [*dhw-sst-downloads*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/dhw-sst-downloads.ipynb)
- *sst*: downloaded NOAA SST data for all sites 2019-sep 2025 (to match when we have logger data)
    - exported from [*dhw-sst-downloads*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/dhw-sst-downloads.ipynb)
- *sst_dhw_combined*: sst and dhw combined to one csv 
- *mmm_all*: MMM for each site 
    - exported from [*extract_mmm*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_upload/extract_mmm.ipynb)
- *insitudhw/*
    - dir contains all insitu dhw csvs individually 
    - exported from [*InSituDHW*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/InSituDHW.ipynb)
- *logger_filtered*: cleaned logger data, filtered for reef survey sites
    -  exported from [*InSituDHW*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/InSituDHW.ipynb)

### [Scripts](https://github.com/brookewicz/belize_bleaching/tree/main/scripts)

#### [PQs](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/pqs/coralnet-2022.ipynb)
- last updated: Apr 23, 2026
- data visualizations of photoquadrat data. analysis of photoquadrats was done in coralnet
- *coralnet-2022* - using 2022-> 2024 data. *scoring of 2022 and 2025 pqs are still in progress in coralnet*
    - outputs *species_cover.csv* in [/stats/input_dfs](https://github.com/brookewicz/belize_bleaching/tree/main/scripts/stats/input_dfs), *pct_cover_generalt4* and *stony_totalclb* in [/plots](https://github.com/brookewicz/belize_bleaching/tree/main/plots/pqs)

#### [Survey](https://github.com/brookewicz/belize_bleaching/tree/main/scripts/survey)
- last updated: Apr 23, 2026
- cleanup and data visualizations of survey data (2019 - 2024)
- raw data from [SCTLD_samples](https://github.com/sagw/SCTLD_samples)
<br>
<br>

- *survey_cleanup* - clean up of raw survey data (conditions and demographics, results in combined_summary.csv that is used further in analysis scripts)
    - outputs: *demo_clean.csv*, *condition_clean.csv*, *combined_summary.csv*, *combined_summary_immunesites.csv* in 'data/survey'
- *qc_survey* - investigate why Feb survey numbers were so much lower than other months. decided to remove this month. 
- *survey_peakclb* - Plots during peak bleaching...can probably delete. I think this is a replicate of plots in
- *SurveySummary* - overview of locations: comparing species composition
- *PieCharts_survey* - line and pie charts of survey data - total and percent bleached over time for each spp 
- *PieCharts_survey-2019* - same as above but using all data from 2019  
- *cbc_survey-all_sites* - mostly boxplots using full sites (not just T1-T6)
- ***cbc_survey-small_del*** - Main survey analysis plots
    - outputs: *'scripts/stats/input_dfs/survey_sp_comp.csv'* and survey plots 

#### [Sankey](https://github.com/brookewicz/belize_bleaching/tree/main/scripts/sankey)
- **Done** (for the most part)
- individual fate tracking
- sankey plots of tagged and immune (subset of tagged) corals
    - *tagged_all-locations* are facetted by location in addition to spp 
    
#### [Temp](https://github.com/brookewicz/belize_bleaching/tree/main/scripts/temp)
- last updated: Apr 23, 2026
##### data_upload
- *dhw-sst-downloads* - 2019-2025 dhw and sst downloaded from NOAA CRW 
    - outputs *dhw.csv*,*sst.csv* in [/temp/output](https://github.com/brookewicz/belize_bleaching/tree/main/data/temp/output)
- *extract_mmm* - extract historical Maximum Monthly Mean (MMM) for each site T1 - T6 
    - outputs *mmm_all.csv* 
- *temp_logger_data* - upload temperature logger data from SCTLD_samples github
    - outputs of all logger files (except *logger_cleaned.csv* and *logger_filtered.csv*) in [/temp/output](https://github.com/brookewicz/belize_bleaching/tree/main/data/temp/output)
    - have not rerun to incl extra survey reef sites in summary file (bc file paths have changed)

##### data_analysis
- *logger_data* - clean and visualize temp logger data 
    - outputs *logger_cleaned.csv* and *daily_summary_logger.csv*
    - map of coordinates - sst vs insitu is at bottom of nb 
- *CRWtemp_plots* - plots of dhw and sst with survey data 
    - outputs *sst_dhw_combined.csv*, *date_percents_long.csv*, *survey_tempsummary.csv* in /data/ and plots in [/plots/temp/](https://github.com/brookewicz/belize_bleaching/tree/main/plots/temp)
- *InSituDHW* - calculate insitu dhws 
    - outputs in [/insitudhw](https://github.com/brookewicz/belize_bleaching/tree/main/data/temp/output/insitudhw) and *logger_filtered.csv*, and *temp_scatterplots/*
- *compare-insitu* - continuation of *InSituDHW*, compares dhw measurements 
- *intervals* - investigate logging intervals
    - only includes 6 main sites
- *hourlydhw* - (using *intervals*) calculate insitu dhw by using hourly logs instead of daily temps
    - only includes 6 main sites

###### temp_scatterplots 
- Insitu vs NOAA SST temperature scatterplots 
- from *InSituDHW.ipynb*

######  testingdhwcalc
- excel spreadsheets used to manually calculate hs_sums and confirm dhw is being calculated correctly 
- temporary -> will be deleted
- dfs from *InSituDHW* and *compare-insitu*

    
#### [Stats](https://github.com/brookewicz/belize_bleaching/tree/main/scripts/stats)
- last updated: July 3, 2026
- goal: analyze impact of heatwave on bleaching, mortality, and community composition of coral populations. Determine how different groups were affected (specie, life history traits, colony size)
<br>

###### GLMMs 
**Q1: Compare Insitu vs NOAA DHW with effect on bleaching proportion**
- glmm analyzing relationship between dhw and bleaching prevalence (using coral survey data)
     - comparing all dhw measurements with bleaching prevalence -> which is best predictor?
 - more details on Q1 found [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Bleaching%20Demographics%20Summary.md#1-what-is-the-extent-of-temperature-stress-at-belize-reefs-during-this-heatwave-and-how-do-in-situ-measurements-compare-to-noaa-satellite-data) and summary of model selection process [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Models.md#glmm-q1-summary)
 - input data: 
    - 'data/survey/combined_summary.csv' and 'scripts/stats/input_dfs/dhw_all_long.csv'
    - also compares insitu dhws (from [*InSituDHW.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/InSituDHW.ipynb))
    
*q1_survey_analysis*
     - glmm that tests different DHW types for 2023 event 



*old versions:*
*REDOglmm_q1-top10sp*
    - (has since been deleted - see commit history)
    - immune sites only - 2023 bleaching event
            - use to compare insitu dhws on bleaching proportion
    - built upon *glmm_q1-top10sp-juvs*: model structure selection and distribution family tests
*glmm_q1-top10sp-juvs*
    - filtered top 9 species, included juveniles, determined best fit data distribution family
*modelselect_q1*
    - initial selection of model structure from deleted nb gmm_q1-top10sp. This model selection determined which factors and interactions to include in the following scripts 
- *glmm_q1-top10sp*
    - excluding juveniles (has been deleted - see commit history)
    - same as *glmm_q1* except only used the top 9 most abundant species 
    - input data: *dhw_all.csv* from /input_dfs (which is exported from *compare-insitu.ipynb* but calculations are in *InSituDHW* and *hourlydhw*)
    - output data: *modelselect_q1* summarises best model for each insitu dhw
- *glmm_q1*  
    - using all species (has been deleted - see commit history) 
   

**Q2: Pattern of Bleaching across species and size classes**
- more details on Q2 found [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Bleaching%20Demographics%20Summary.md#2-what-is-the-pattern-of-bleaching-across-species-life-history-groups-and-locations) and summary of model selection process [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Models.md#glmm-q2-summary)
- *REDOglmm_q1-top10sp-fullsites*
    - use decisions about model structure from Q1 -> apply full dataset to ask questions about general bleaching patterns

**Q3: Pattern of mortality from heat stress across species and size classes**
- more details on Q3 found [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Bleaching%20Demographics%20Summary.md#3-what-is-the-pattern-of-mortality-across-species-life-history-groups-and-locations) and and summary of model selection process [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Models.md#glmm-q3-summary)
    - Q3a: What is the pattern of mortality across species and life history traits from severe heat events?
    - Q3b: how does the community respond to back-to-back bleaching events?
    - Q3c: pattern of mortality from bleaching across locations?

*glmm_q3*
- address q3a: tested different fixed effects (current dhw, peak dhw, pre/post heatwave) on survey count data 
    - see [Obsidian md](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Models.md#previous-tests-1) for summary notes 

*glmm_q3-fullsite_peak*
- after deciding on peak dhw for best heat-related fixed effect (in *glmm_q3 nb*), test on full site dataset

*glmm_q3_SA*
- convert counts to scaled abundance (rough surface area estimate) and use peak DHW
- working on addressing Q3a and Q3b (and partially Q3c)

*glmm_q3_SA_nojuv*
- same exact analysis but remove small colonies <4cm

**Q5: How do different species respond to and recover from bleaching?**
- tagged colony data
- see [here](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Models.md#glmm-q5-summary) for current model selection and analysis progress

*glmm_q5*
- start analysis:
    - effect of dhw on bleaching severity (across spp)
    - effect of bleaching on tissue loss (across spp)

    
###### NMDS
- *nmds*
    - community shifts from the heatwave/bleaching event (uses photoquadrat data) for [Q4](https://github.com/brookewicz/ObsidianVault/blob/main/Demographics/Bleaching%20Demographics%20Summary.md#4-how-does-bleaching-shift--community-composition)
    - input data: 'input_dfs/species_cover.csv' 
##### Input_dfs
- *dhw_all_long.csv* exported from [*scripts/InSituDHW.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/InSituDHW.ipynb)
    - used in GLMMs
- *species_cover.csv* exported from [*scripts/coralnet-2022.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/pqs/coralnet-2022.ipynb)
- *survey_sp_comp.csv* exported from ...idk where this came from 
  




### [Plots](https://github.com/brookewicz/belize_bleaching/tree/main/plots)
last updated: May 19, 2026
#### PQs 
- from [*coralnet-2022*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/pqs/coralnet-2022.ipynb)
- *plot_filtered* edited in ppt
#### Stats
- PRELIM emmeans plots from [*glmm_q1.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/stats/glmm_q1.ipynb)

#### Survey
- spp conditions over time from [*cbc_survey-small_del.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/cbc_survey-small_del.ipynb)
- immune/linepie plots from [*PieCharts_survey-2019.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/PieCharts_survey-2019.ipynb)

#### Tagged
- species tissue loss. Made by Tristin Henson in R 
- *sankey_immune* from [*tagged_immune.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/sankey/tagged_immune.ipynb)

#### Temp
- dhw & condition prevalence plots from [*CRWtemp_plots.ipynb*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/CRWtemp_plots.ipynb)
