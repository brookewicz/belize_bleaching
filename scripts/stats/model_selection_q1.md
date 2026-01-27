{\rtf1\ansi\ansicpg1252\cocoartf2761
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;\f1\fswiss\fcharset0 Helvetica-Oblique;}
{\colortbl;\red255\green255\blue255;\red0\green0\blue0;}
{\*\expandedcolortbl;;\cssrgb\c0\c0\c0;}
\margl1440\margr1440\vieww15020\viewh10880\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs28 \cf0 Model Selection\
Started with dredge with 2 way interaction for all: \
cglmmTMB(cbind(clb_clp, demo_count - clb_clp) ~ crw_dhw + species_code + size_class + crw_dhw:species_code +crw_dhw:size_class + species_code:size_class + (1|location_name),\
	family = binomial,\
	data = crw_joined,\
	na.action = na.fail)\
\
CRW - model crw_22\
	 
\f1\i remove size class completely \

\f0\i0 \
DHW_1a (daily mean mmm) - m1a_24\
	
\f1\i \cf2 remove temp:size and sp:size (size interactions)\
\

\f0\i0 \cf0 DHW_1b (daily max mmm) - m1b_56 \
	
\f1\i ZERO INFLATION, remove temp:size\
	still has some violations - dispersion and outlier test significant (dharma)\
\

\f0\i0 DHW_1d (night mmm) - m1b_56  ??? Oops duplicate where is this one? \
	
\f1\i ZERO INFLATION, remove temp:size\
	still has some violations - dispersion and outlier test significant (dharma)\
\

\f0\i0 DHW_2a (daily mean offset) - dhw2a_2way0 \
	
\f1\i ZERO INFLATION, full model \
	still has some violations - dispersion and outlier test significant (dharma)\
\

\f0\i0 DHW_2b (daily max offset) - dhw2b_2way0 \
	
\f1\i ZERO INFLATION, full model \
	still has some violations - dispersion and outlier test significant (dharma)\
\

\f0\i0 DHW_2d ???
\f1\i \

\f0\i0 \
DHW_3a (hourly mmm) - dhw3a_2way0 \
	
\f1\i ZERO INFLATION, full model \
	still has some violations - KS test and quantile residual deviations (dharma) \

\f0\i0 \
DHW_3b (hourly offset) - m3b_56\
	
\f1\i ZERO INFLATION, remove temp:size\
	still has some violations - quantile residual deviations (dharma) }