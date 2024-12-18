#### Line up DHW with Belize based on central reef latitude and longitude

# Load necessary libraries
library(lubridate)
library(tidyverse)

# Set the data directory
data_directory <- "/Users/mdoccers/Desktop/belize_bleaching/data/"

# Set up theme for plots (optional)
my_theme <- theme_classic() +
  theme(axis.title.x = element_text(size = 20, color = "black"), 
        axis.title.y = element_text(size = 20, color = "black"), 
        text = element_text(size = 16)) +
  theme(axis.text.y = element_text(size = 16, color = "black"), 
        axis.text.x = element_text(size = 16, color = "black", angle = 0, vjust = .0)) +
  theme(legend.text = element_text(size = 16),
        legend.title = element_text(size = 18, face = "bold")) +
  theme(plot.title = element_text(size = 22, face = "bold"))

### Read in data file
coral_clean <- read_csv("data/coral_clean.csv")

# Create a combined date column from year, month, and day columns
coral_clean$combined_date <- as.Date(paste(coral_clean$year, coral_clean$month,
                                           coral_clean$day, sep = "-"))

# Check unique combined dates
unique(coral_clean$combined_date)

# Create a sequence of years from 1999 to 2024
result_dates <- unique(coral_clean$combined_date)
years <- 1999:2024

# Set central reef latitude and longitude (for Belize)
latitude <- 16.86828
longitude <- -88.08310

# Create a new dataframe with result dates, latitude, and longitude
new_df <- data.frame(result_dates, latitude, longitude)

# Initialize an empty dataframe for DHW data
combined_dhw_df <- data.frame(Date = character(), DHW = numeric(), stringsAsFactors = FALSE)

# Print summary of the new dataframe
summary(new_df)

# Loop through each date in new_df and download DHW data
for (i in 1:nrow(new_df)) {
  date <- new_df$result_dates[i]
  latitude <- new_df$latitude[i]
  longitude <- new_df$longitude[i]
  
  # Construct the URL to download the data for the specific date, latitude, and longitude
  url <- paste0("https://coastwatch.pfeg.noaa.gov/erddap/griddap/NOAA_DHW.csv?CRW_DHW[(",date,"T12:00:00Z)][(",latitude,")][(",longitude,")]")
  
  # Download the data
  temp_dhw_df <- read.csv(url)
  
  # Add Latitude and Longitude columns to the dataframe
  temp_dhw_df$Latitude <- latitude
  temp_dhw_df$Longitude <- longitude
  
  # Combine the new data with the main dataframe
  combined_dhw_df <- rbind(combined_dhw_df, temp_dhw_df)
  
  # Print progress
  print(paste("Processed row", i, "of", nrow(new_df)))
}

# View the combined DHW dataframe
View(combined_dhw_df)

# Remove every other row, as it might be a repeated header row
combined_dhw_df <- combined_dhw_df[(seq_len(nrow(combined_dhw_df)) %% 2) == 0,]

# Check the cleaned dataframe
combined_dhw_df <- as_tibble(combined_dhw_df)

# Write the combined data to a CSV file
write_csv(file = file.path(data_directory, "belize_dhw_2024.csv"), combined_dhw_df)

# Convert 'time' column in combined_dhw_df to just the date format
combined_dhw_df <- combined_dhw_df %>%
  mutate(date_only = as.Date(time, format = "%Y-%m-%dT%H:%M:%SZ"))

# Ensure latitude and longitude in both data frames are of type double
combined_dhw_df <- combined_dhw_df %>%
  mutate(latitude = as.double(latitude),
         longitude = as.double(longitude))

coral_clean <- coral_clean %>%
  mutate(latitude = as.double(latitude),
         longitude = as.double(longitude))

# Rename 'date_only' to 'combined_date'
combined_dhw_df <- combined_dhw_df %>%
  rename(combined_date = date_only) 

# Perform the left join after rounding
coral_dhw <- merge(coral_clean, combined_dhw_df, by = 'combined_date')

write.csv(coral_dhw, "/Users/mdoccers/Desktop/belize_bleaching/data/coral_clean_dhw.csv")
