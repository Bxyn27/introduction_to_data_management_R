
# =============================================================================
# INSTALL AND LOAD PACKAGES FOR THE R TRAINING
# =============================================================================
# We will use p_load() from the pacman package.
# p_load() installs a package if it is not already installed,
# and loads it if it is already available.

# Ensure the pacman package is installed
if (!require("pacman")) install.packages("pacman")

# Install and load packages used during the training
pacman::p_load(
  here,       # helps manage file paths relative to the R project
  tidyverse,  # data manipulation, tidying, visualisation and reading .csv files
  janitor,    # cleaning variable names and simple tabulations
  readxl,     # importing Excel .xls and .xlsx files
  haven,      # importing Stata .dta files
  lubridate,  # working with dates and times
  sf,         # modern spatial data objects
  sp,         # older S4 spatial data objects
  S7,         # newer R object-oriented system
  shiny,       # building interactive dashboards
  here,
  tidyverse,
  janitor,
  readxl,
  haven,
  lubridate,
  writexl,    # export data to Excel
  flextable,  # create formatted tables
  officer,
  dplyr# export formatted tables to Word
) 

#Create main function
if (!dir.exists("Data")) dir.create("Data")
if (!dir.exists("script")) dir.create("script")
if (!dir.exists("Outputs")) dir.create("Outputs")


census_data <- read.csv (file ="Data/01_census_data.csv")

#Explore the structure of the data
dim(census_data)
str(census_data)
class(census_data)
names(census_data)
glimpse(census_data)
slice_head(census_data, n =  10) # returs first 10
head(census_data)
tail(census_data)
sample(census_data)
slice_min(census_data, census_data$age) #indexing

census_data <- census_data |> 
rename(age= Census_Age,
       date = Census_date,
       sex= Census_Sex,
       block= Census_block_number,
       zone = Census_zone_number,
       consent= Census_Consent,
       community = PIN_Community_code,
       assent = Census_Assent,
       PIN = pin) 
#Using Janitor
census_data3 <- census_data |>  clean_names()
names (census_data3)
names (census_data)

census_data |> slice_max(age) # using pipes

census_data <- census_data |> 
  mutate(age_grp = case_when(age<=14 ~ "<15",
                                 age>=15 & age<=17 ~ "15 - 17",
                                 age>=18 & age<=24 ~ "18 - 24",
                                 age>=25 & age<=29 ~ "25 - 29",
                                 age>=30 & age<=39 ~ "30 - 39",
                                 age>=40 & age<=49 ~ "40 - 49",
                                 age>=50 & age<=59 ~ "50 - 59",
                                 age>=60 ~ "60+"
                                 )
  )
#Select    
census_data |>  select (PIN, age, sex, age_grp)   
##select without
census_data |>  select (-PIN)  
census_data [ , -"age"]

census_data |>  select (-c(-age, -sex )) ## selecting only the onces named
census_data |>  select (-c(age, sex )) #selects everything without the ones named

#Summerise getting min, mean, minimum and max
census_data |>  
  summarise (mean_age = mean(age),
            min_age = min(age),
            max_age = max(age)
  )
                           
census_data |>  
  reframe (mean_age = mean(age),
             min_age = min(age),
             max_age = max(age),
             age_quintile = quantile(age)
  )

census_data |>  
  summarise (mean_age = mean(age),
           min_age = min(age),
           max_age = max(age)
          # age_quintile = quantile(age)
  )

 
#Group by
census_data |> 
  group_by(sex, community) |>  # works up to here
  summarise (mean_age = mean(age),
           min_age = min(age),
           max_age = max(age)
)

#Count  
census_data |> 
  count(community, sex, age_grp)

#Filter
census_data |> 
  filter(age>=15) |> 
  count(sex)

census_data |> 
  filter(age>=15) |> 
  count(sex, community)  

census_data |> 
  clean_names() |> 
  filter(age_grp = "15-17")



getwd

