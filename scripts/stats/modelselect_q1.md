# Model Selection
Started with dredge with 2 way interaction for all: 
glmmTMB(cbind(clb_clp, demo_count - clb_clp) ~ crw_dhw + species_code + size_class + crw_dhw:species_code +crw_dhw:size_class + species_code:size_class + (1|location_name),
	family = betabinomial,
	data = crw_joined,
	na.action = na.fail)

CRW - model crw_22
	remove size class completely 

DHW_1a (daily mean mmm) - dhw1a_beta_8
	remove interactions

DHW_1b (daily max mmm) - dhw1b_beta_8 
	remove interactions

DHW_1d (night mmm) - night_beta6
	remove size and all interactions (just spp)

DHW_2a (daily mean offset) - dhw2a_beta6 
	remove size and all interactions

DHW_2b (daily max offset) - dhw2b_beta6 
	remove size and all interactions

DHW_2d (night mmm offset) - nighto_beta6
	remove size and all interactions

DHW_3a (hourly mmm) - dhw3a_beta6
	remove size and all interactions


DHW_3b (hourly mmm offset) - dhw3b_beta22
	remove size completely 
	