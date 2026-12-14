## code to prepare internal `TS_Variables` and `At_Age_TS_Variables` lookup tables

TS_Variables <- read.csv('data-raw/TS_Variables.csv')
At_Age_TS_Variables <- read.csv('data-raw/At_Age_TS_Variables.csv')

usethis::use_data(TS_Variables, At_Age_TS_Variables, internal = TRUE, overwrite = TRUE)
