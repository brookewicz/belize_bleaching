####### data_management
library(tidyverse)
getwd()
coral_condition <- read_csv("data/CBC_Coral_Conditions.csv")

coral_condition <- coral_condition %>%
  mutate(count = replace_na(count, 1),
         max_height = replace_na(max_height, 0),
         percent_mortality = replace_na(percent_mortality, 0),
         condition_code = replace_na(as.character(condition_code), "clb"))

anyNA(coral_condition)
View(coral_condition)

coral_demographic <- read_csv("data/CBC_Coral_Demographics.csv")

coral_demographic

coral_demographic$condition_code <- "healthy"


coral_condition_select <- coral_condition %>% dplyr::select(site_code, location_name, latitude,
                                                            longitude, day, month, year, scientific_name, condition_code,
                                                            count)
                                                          
# Assuming coral_demographic is the name of your dataframe
coral_demographic <- coral_demographic %>%
  rename(count = Total)

coral_demographic_select <- coral_demographic %>% dplyr::select(site_code, location_name, latitude,
                                                                longitude, day, month, year, scientific_name, condition_code,
                                                                count)

clean_coral <- rbind(coral_condition_select, coral_demographic_select)

### dates are in different formats, easier to do outside

write.csv(clean_coral, "/Users/mdoccers/Desktop/belize_bleaching/data/coral_clean(ish).csv")
