# Belize Bleaching 
- analysis of bleaching data from 2023 heatwave of belize coral populations
- raw data comes from https://github.com/sagw/SCTLD_samples 

## Biostats:
- important script files:
    - glm (mostly just testing things, not using these models)
    - glmm - using bleaching count data and negative binomial 
    - glmm_proportion - using proportion data and binomial
    - glmm_proportion_dhw - proportion data with dhw instead of logger data 

## File Directory:
### data
- **survey data**
    - demo_clean_raw: demographics part of survey data - raw but cleaned up for easier data manipulation
    - condition_clean_raw: conditions part of survey data - raw but cleaned up for easier data manipulation
    - condition_clean_long: raw conditions sheet but cleaned up and pivoted long 

        - these are combined demographics and condition data sheets: 
    - clb_clp_total: cleaned up survey data with clp, clb, and total colony sums
    - survey_summed: survey data summarized by **date** with counts and percentages of bleached, paled, and healthy colonies

### scripts 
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
- **surveys**
    - cleanup and data visualizations of survey data (both pre heatwave and during RAPID sampling)
- **coralnet**
    -  *in progress*
    -  download coralnet bleaching data
    -  goal: analyze changes in percent cover and species composition (incl. coral species and benthic functional groups) before and after heatwave
