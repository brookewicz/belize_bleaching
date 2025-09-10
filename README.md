# Belize Bleaching 
- analysis of bleaching data from 2023 heatwave of belize coral populations
- raw data comes from https://github.com/sagw/SCTLD_samples 

## File Directory:
### data
- **survey**
    - *condition_clean*: conditions part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
    - *condition_clean_long*: raw conditions sheet but cleaned up and pivoted long (filtered sites T1-T6)
    - *demo_clean*: demographics part of survey data - raw but cleaned up for easier data manipulation (filtered sites T1-T6)
    - *combined_summary* - combined and cleaned survey data -> use further in analysis
- **temp**


### scripts 
- **surveys**
    - cleanup and data visualizations of survey data (both pre heatwave and during RAPID sampling)
    - *SurveySummary* - overview of locations: comparing species composition
    - *survey_cleanup* - clean up of raw survey data (conditions and demographics, results in combined_summary.csv that is used further in analysis scripts)
    - *survey_analysis* (previously named *cbc_survey-with_inshore*) - analysis of all survey data
    - *cbc_survey* (in process of transitioning to *survey_analysis*) - previous analysis nb. currently has all the survey analysis plots. need to transition to *survey_analysis.ipynb* to include inshore sites 
      
- **models**
    - *in progress* 
    - glmms 
    - goal: analyze factors of bleaching (species, life history, size, location, temp) and their significance to bleaching prevalence 
    - (see above in [Biostats] section) 
- **sankey**
    - sankey plots of tagged and immune (subset of tagged) corals
    - individual fate tracking
- **temp**
    - DHW: download NOAA dhw and sst data
        - (& copy) to download pre2023 data 
    - temp_plots & temp_plots_withoutpre2023: plots of dhw and sst 
    - temp_logger_data: upload temperature logger data from SCTLD_samples github
- **summaries**
    - Data_summary_stats: data visualization overview (for biostats class)
    - data_overview: original data vis overview (from matt script)

- **coralnet**
    -  *in progress*
    -  download coralnet bleaching data
    -  goal: analyze changes in percent cover and species composition (incl. coral species and benthic functional groups) before and after heatwave

## Biostats:
- important script files:
    - glm (mostly just testing things, not using these models)
    - glmm - using bleaching count data and negative binomial 
    - glmm_proportion - using proportion data and binomial
    - glmm_proportion_dhw - proportion data with dhw instead of logger data 
