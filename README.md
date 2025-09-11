# Belize Bleaching 
- analysis of bleaching data from 2023 heatwave of belize coral populations
- raw data comes from https://github.com/sagw/SCTLD_samples 

## File Directory:
### [data](https://github.com/brookewicz/belize_bleaching/tree/main/data)
- **survey**
    - *condition_clean*: conditions part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
  
    - *demo_clean*: demographics part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
    - *combined_summary* - combined and cleaned survey data -> use further in analysis
        - exported from [*survey_cleanup*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/survey_cleanup.ipynb), input for [*cbc_survey*](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/survey/cbc_survey.ipynb)
- **temp**
    - *all_dhw* - downloaded NOAA CRW DHW data for all sites 2022-sep 2025 (script in DHW-Copy1.ipynb)

### [scripts](https://github.com/brookewicz/belize_bleaching/tree/main/scripts)
- **surveys**
    - cleanup and data visualizations of survey data (2019 - 2024)
    - raw data from [SCTLD_samples](https://github.com/sagw/SCTLD_samples)

    - *survey_cleanup* - clean up of raw survey data (conditions and demographics, results in combined_summary.csv that is used further in analysis scripts)
    - *SurveySummary* - overview of locations: comparing species composition
    - *cbc_survey* - (*in progress*) currently has all the survey analysis plots 
- **sankey**
    - sankey plots of tagged and immune (subset of tagged) corals
    - individual fate tracking
- **temp**
    - *all_dhw_sst* - 2022-2024 dhw and sst downloaded from NOAA CRW 
    - *DHW* -  download NOAA dhw and sst data for sampling dates only. don't think I will be using..

    - *temp_plots* & *temp_plots_withoutpre2023* - (*in progress*) plots of dhw and sst 
    - *temp_logger_data* - (*in progress*) upload temperature logger data from SCTLD_samples github

- **summaries**
    - *might be getting rid of. trying to transition everything to cbc_survey*
    - Data_summary_stats: data visualization overview (for biostats class)
    - data_overview: original data vis overview (from matt script)

- **coralnet**
    -  *in progress*
    -  download coralnet bleaching data
    -  goal: analyze changes in percent cover and species composition (incl. coral species and benthic functional groups) before and after heatwave
    
- **models**
    - *in progress* 
    - glmms 
    - goal: analyze factors of bleaching (species, life history, size, location, temp) and their significance to bleaching prevalence 
    - (see below in Biostats section)
  
## Biostats:
- important script files:
    - glm (mostly just testing things, not using these models)
    - glmm - using bleaching count data and negative binomial 
    - glmm_proportion - using proportion data and binomial
    - glmm_proportion_dhw - proportion data with dhw instead of logger data 
