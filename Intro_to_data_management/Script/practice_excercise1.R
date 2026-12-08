library(tidyverse)
library(janitor)
census_data <- read_excel("Data/01_census_data.xlsx") |>
 clean_names() 
names(census_data)


#======================================================
#2. Create simple indicator variables
#these are stored as TRUE or FALSE.
census_data <- census_data |>
  mutate(
    # Sex
    male = census_sex == 1,
    female = census_sex == 2
  )
    
    # Age
census_data <- census_data |> 
      mutate(age_grp = 
               case_when(census_age<=14 ~ "<15",
                         census_age>=15 & census_age<=17 ~ "15 - 17",
                         census_age>=18 & census_age<=24 ~ "18 - 24",
                         census_age>=25 & census_age<=29 ~ "25 - 29",
                         census_age>=30 & census_age<=39 ~ "30 - 39",
                         census_age>=40 & census_age<=49 ~ "40 - 49",
                         census_age>=50 & census_age<=59 ~ "50 - 59",
                         census_age>=60 ~ "60+",
                         adult = census_age>=18
                         
                         )
     )

#Adult Age
census_data <- census_data |>
  mutate(
    adult = census_age>=18)

#consent/ assent   
census_data <- census_data |>
  mutate(
    # Consent / assent
    consented = census_consent == 1,
    assented = census_assent == 1
  )

glimpse(census_data) #we want to see out data

#3. Indicator 1: How many people were enumerated?
#summarise
census_data |>
  summarise(
    enumerated = n()
  )

#4. Indicator 2: How many were male and female?
census_data |>
  summarise(
    males = sum(male, na.rm = TRUE),
    females = sum(female, na.rm = TRUE)
  )

#4b.census_data |>
  count(census_sex)
  

#5. Indicator 3: What percentage were male and female?
census_data |>
  summarise(
    enumerated = n(),
    males = sum(male, na.rm = TRUE),
    percentage_male = 100 * mean(male, na.rm = TRUE),
    
    females = sum(female, na.rm = TRUE),
    percentage_female = 100 * mean(female, na.rm = TRUE),
    
  )

#6. Indicator 4: What percentage consented?

census_data |>  
  summarise (consented = mean(consented),
             min_consented = min(consented),
             percentage_consented = 100 * mean(consented, na.rm = TRUE)
) # our code

#TG's code

census_data |>
  summarise(
    enumerated = n(),
    consented = sum(consented, na.rm = TRUE),
    percentage_consented = 100 * mean(consented, na.rm = TRUE)
  )

