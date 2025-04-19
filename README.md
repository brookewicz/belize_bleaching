# Belize Bleaching 
- analsis of bleaching data from 2023 heatwave of belize coral populations
- raw data comes from https://github.com/sagw/SCTLD_samples 

## Biostats:
- important script files:
    - glm (mostly just testing things, not using these models)
    - glmm - using bleaching count data and negative binomial 
    - glmm_proportion - using proportion data and binomial 

## File Directory:
### data
- **survey data**
    - demo_clean_raw: demographics part of survey data - raw but cleaned up for easier data manipulation
    - condition_clean_raw: conditions part of survey data - raw but cleaned up for easier data manipulation
    - condition_clean_long: raw conditions sheet but cleaned up and pivoted long 

        - these are combined demographics and condition data sheets: 
    - clb_clp_total: cleaned up survey data with clp, clb, and total colony sums
    - survey_summed: survey data summarized by **date** with counts and percentages of bleached, paled, and healthy colonies 
