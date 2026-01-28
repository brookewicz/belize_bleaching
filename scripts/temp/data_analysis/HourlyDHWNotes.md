# Hourly DHW Summary Notes 

## Time logs 
- missing logs are determined AFTER filling in

**Bread and Butter**
- start date: 2024-04-29 at 00:50 (almost 1am)
    - ...which i'm realizing doesnt make sense???
- 11 missing hourly logs across 3 dates 

**Hangman** 
- start date: 2024-04-29 at 2:00 (2 am)
    - ...which also doesn't make sense -> is there some kind of delay in logging? after we put the loggers out?
- 9 missed hourly logs across 4 days

**CBC Lagoon**
- start date: 2022-12-07 at 19:39 (almost 8pm)
- 31 missed hourly logs across 8 dates 

**CBC30N**
- start date: 2022-12-07 at 19:39:00 (almost 8pm)
- 35 missing logs across 8 dates 

**Curlew**
- start date: 2022-05-24 at 06:00:29 (6am)
- 2519 missing logs across 208 dates (mostly in 2022)
    - 15% of total missing

**SR30N** 
- start date: 2022-05-23 at 02:00:19 (2 am)
- 2349 missing logs across 199 dates (mostly in 2022)
    - 1% of total missing 

## Failed Hourly DHW 
- see [here](https://github.com/brookewicz/belize_bleaching/blob/main/scripts/temp/data_analysis/hourlydhw.ipynb) under "Investigate failed dhw"
- curlew and sr30n were the only locations that failed the minimum number of logs to calculate dhw 
- sr30n has first log at '2022-05-23' however alot of logging NAs during 2022
- first hourly dhw value calculated for sr30n at 2023-02-27
- looks like at least in parts of 2022 -> sr30n & curlew logged every 2 hours 
    - which is why we were able to get daily dhw calculations for this time period, but are unable to calculate based on hourly logs 

- i think we are just going to have to accept these missing values bc i dont want to change the equation or standards I set 
