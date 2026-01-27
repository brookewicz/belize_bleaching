# Model Selection
Started with dredge with 2 way interaction for all: 
glmmTMB(cbind(clb_clp, demo_count - clb_clp) ~ crw_dhw + species_code + size_class + crw_dhw:species_code +crw_dhw:size_class + species_code:size_class + (1|location_name),
	family = binomial,
	data = crw_joined,
	na.action = na.fail)

CRW - model crw_22
	 remove size class completely 
	betabinomial!!

- in process of switching these to beta binomial since I am stupid - 
DHW_1a (daily mean mmm) - dhw1a_beta_8
	remove interactions
	beta binomial

DHW_1b (daily max mmm) - m1b_56 
	ZERO INFLATION, remove temp:size
	still has some violations - dispersion and outlier test significant (dharma)

DHW_1d (night mmm) - m1d_56
	ZERO INFLATION, remove temp:size
	still has some violations - dispersion and outlier test significant (dharma)

DHW_2a (daily mean offset) - dhw2a_2way0 
	ZERO INFLATION, full model 
	still has some violations - dispersion and outlier test significant (dharma)

DHW_2b (daily max offset) - dhw2b_2way0 
	ZERO INFLATION, full model 
	still has some violations - dispersion and outlier test significant (dharma)

DHW_2d ???

DHW_3a (hourly mmm) - dhw3a_2way0 
	ZERO INFLATION, full model 
	still has some violations - KS test and quantile residual deviations (dharma) 

DHW_3b (hourly offset) - m3b_56
	ZERO INFLATION, remove temp:size
	still has some violations - quantile residual deviations (dharma) 