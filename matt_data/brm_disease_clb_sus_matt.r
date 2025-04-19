# Load the data

# (code from matt doherty)
library(brms)
data <- read_csv("Desktop/matt_modelling/adj_dhd_df.csv")%>%
  filter(!condition %in% c("Other")) 

data <- mutate(data, growth_form = case_when(
  spp_full %in% c("Colpophyllia natans", "Pseudodiploria strigosa", "Meandrina meandrites", "Montastraea cavernosa", "Orbicella annularis",
                  "Orbicella faveolata","Siderastrea siderea", "Siderastrea radians", "Dichocoenia stokesii", "Diploria labyrinthyformis",
                  "Eusmilia fastigiata", "Favia fragum", "Stephanocoenia intersepta", "Mussa angulosa", "Scolymia spp.") ~ "Stress Tolerant",
  spp_full %in% c("Agaricia spp.", "Leptoseris", "Madracis decactis", "Porites porites", "Porites astreoides", "Isophyllia sinuosa", "Mancina areolata",
                  "Helioseris cucullata", "Mycetophellia spp.") ~ "Weedy",
  TRUE ~ NA_character_  # If none of the conditions match, set to NA
))

# Categorize coral species based on susceptibility to disease
data <- mutate(data, susceptibility_category = case_when(
  spp_full %in% c("Colpophyllia natans", "Dendrogyra cylindrus", "Dichocoenia stokesii", 
                  "Diploria labyrinthiformis","Diploria labyrinthyformis", "Eusmilia fastigiata", 
                  "Meandrina meandrites", "Pseudodiploria strigosa", 
                  "Pseudodiploria clivosa") ~ "Highly Susceptible",
  
  spp_full %in% c("Orbicella annularis", "Orbicella faveolata", "Orbicella franksi", 
                  "Montastraea cavernosa", "Solenastrea bournoni", 
                  "Stephanocoenia intersepta", "Siderastrea siderea", "Siderastrea radians") ~ "Intermediately Susceptible",
  
  spp_full %in% c("Agaricia agaricites", "Agaricia spp.", "Mycetophellia spp.", 
                  "Madracis arenterna", "Madracis decactis", "Favia fragum", "Helioseris cucullata", "Mancina areolata", 
                  "Mussa angulosa", "Scolymia spp.", "Isophyllia spp.", "Isophyllia sinuosa") ~ "Presumed Susceptible",
  
  spp_full %in% c("Porites astreoides", "Porites porites", "Porites divaricata", 
                  "Porites furcata", "Acropora palmata", "Acropora cervicornis", 
                  "Oculina spp.", "Cladocoraarbuscula") ~ "Low Susceptible",
  
  TRUE ~ NA_character_  # If none of the conditions match, set to NA
))


# Proceed with data preparation for model fitting
data <- dplyr::select(data, -matches("(?i)^latitude$|^longitude$"))
data <- mutate(data, dhw = ifelse(is.na(dhw), 0, dhw))
data <- filter(data, condition %in% c("Healthy", "Paling", "Bleached", "Whole colony mortality"))

# Expand the data to handle counts
data <- data %>%
  uncount(count) %>%
  mutate(count = 1)

# Define the model formula
growth_sctld_formula <- bf(condition ~ dhd_adjusted + growth_form + susceptibility_category + (dhd_adjusted | spp_full))

# Define your priors explicitly
priors <- get_prior(growth_sctld_formula, data = data, family = categorical())

#Fit the Bayesian multinomial logistic regression model using all available cores
growth_sctld_model <- brm(
  growth_sctld_formula, 
  data = data, 
  prior = priors,
  family = categorical(), 
  chains = 4,            
  threads = threading(threads = 11), 
  iter = 4000,         
  warmup = 1000,        
  thin = 10,
  save_pars = save_pars(all = TRUE),            
  control = list(adapt_delta = 0.99, max_treedepth = 15)
)
