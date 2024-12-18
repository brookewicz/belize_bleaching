# Load necessary libraries
library(tidyverse)
library(mgcv)

# Read in the cleaned data with DHW information
clean_coral <- read_csv("data/coral_clean_dhw.csv")

# Categorize the condition codes
clean_coral <- clean_coral %>%
  mutate(condition_code = str_to_lower(condition_code), # Convert all codes to lowercase
         condition_code = case_when(
           str_detect(condition_code, "clp") ~ "clb",    # Replace clp with clb
           str_detect(condition_code, "tl") ~ "tl",      # Standardize all "tl" variations to "tl"
           str_detect(condition_code, "clb") ~ "clb",    # Standardize all "clb"
           condition_code == "healthy" ~ "healthy",      # Keep healthy as is
           TRUE ~ "other"                               # Anything else to "other"
         ))

# Compute DHD
clean_coral <- clean_coral%>% mutate(dhd = CRW_DHW*7)

# Calculate total counts by DHW for all conditions
total_counts <- clean_coral %>%
  group_by(dhd) %>%
  summarise(total_count = sum(count), .groups = 'drop')

# Calculate counts by condition and DHW, then calculate percentages
data_percentages <- clean_coral %>%
  group_by(combined_date, dhd, condition_code) %>%
  summarise(count = sum(count), .groups = 'drop') %>%
  left_join(total_counts, by = "dhd") %>%
  mutate(percentage = (count / total_count) * 100)

# Reorder columns and prepare for modeling
data_percentages <- data_percentages %>%
  select(combined_date, condition_code, percentage, dhd)

# Ensure the combined_date is in date format
data_percentages <- data_percentages %>%
  mutate(combined_date = as.Date(combined_date))

# Adjust percentages for beta regression, ensuring no 0 or 100 values
data_percentages <- data_percentages %>%
  mutate(adjusted_percentage = pmin(pmax(percentage, 0.1), 99.9) / 100)

# Fit GAM models with beta family for each condition separately
conditions <- c("healthy", "clb", "tl", "other")
gam_models <- list()

for (cond in conditions) {
  data_cond <- filter(data_percentages, condition_code == cond)
  formula <- as.formula("adjusted_percentage ~ s(dhd, k = 5)")
  gam_models[[cond]] <- gam(formula, data = data_cond, family = betar(link = "logit"), method = "REML")
}

# Summary of the models
for (cond in conditions) {
  print(paste("Model summary for:", cond))
  print(summary(gam_models[[cond]]))
}

# Load necessary library for plotting
library(ggplot2)

# Create a new dataframe for storing predicted values from the GAM models
predictions <- data.frame()

# Loop over each condition and create predictions from the GAM models
for (cond in conditions) {
  data_cond <- filter(data_percentages, condition_code == cond)
  
  # Generate predictions from the GAM model
  pred <- data.frame(
    dhd= data_cond$dhd,
    fitted_values = predict(gam_models[[cond]], type = "response"),
    condition_code = cond
  )
  
  # Add to the predictions dataframe
  predictions <- rbind(predictions, pred)
}

# Plot the fitted GAM models using ggplot
ggplot(predictions, aes(x = dhd, y = fitted_values, color = condition_code)) +
  geom_line(size = 0.8) +
  labs(title = "Fitted GAM Models for Coral Conditions", 
       x = "Degree Heating Weeks (CRW_DHW)", 
       y = "Fitted Percentage of Condition") +
  theme_minimal() +
  my_theme +
  scale_color_manual(values = c("healthy" = "green", "clb" = "red", "tl" = "orange", "other" = "blue")) +
  theme(legend.title = element_blank()) +
  theme(legend.position = "bottom")

