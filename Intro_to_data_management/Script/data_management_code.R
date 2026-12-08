#------------------------------#


#Clear/Clean
rm(list = ls())
#=========================================================#
#Load Required Packages
#=========================================================#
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
   lubridate, #helps with cleaning out dates
   stringr,
   writexl,    # export data to Excel
   flextable,  # create formatted tables
   officer,
   labelled,
   dplyr# export formatted tables to Word
  ) 


#=========================================================#
#Create Working Folder
#=========================================================#

#Create main function
  if (!dir.exists("Data")) dir.create("Data") 
  if (!dir.exists("script")) dir.create("script")
  if (!dir.exists("Outputs")) dir.create("Outputs")



#=========================================================#
#Import Dataset
#=========================================================#
  census_data <- read_csv("Data/01_census_data_x.csv") |> 
   clean_names()
  mfs_data <- read_csv("Data/02_mfs_data.csv") |> 
  clean_names()
  sputum_eligible <- read_csv("Data/03_sputum_eligible_data.csv") |> 
   clean_names()
  sputum_results <- read_csv("Data/04_sputum_results_long.csv") |> 
  clean_names()

  names(census_data)
  names(mfs_data)
  names(sputum_eligible)
  names(sputum_results)

#=========================================================#
#Checking for dups
#=========================================================#
#Count  
  census_data |> 
   count(pin, census_sex)
#dups
  census_data |> 
  count(pin) |> 
  
  filter(n > 1)


#Count  
  mfs_data |> 
   count(pin, reception_in_sex)

  mfs_data |> 
   count(pin) |> 
   filter(n > 1)

  sputum_eligible |> 
   count(pin) |> 
   filter(n > 1)

#Count  
  sputum_eligible |> 
   count(pin)

  sputum_results |> 
   count(pin) |> 
   filter(n > 1)

#=========================================================#
#Reshaping/pivoting
#=========================================================#

  wide_results <- pivot_wider(sputum_results,
                             id_cols = pin,
                             names_from = sputum_sample,
                             values_from = -c(pin, sputum_sample)

   )
                        
  wide_results1 <- pivot_wider(sputum_results,
                         id_cols = pin,
                         names_from = sputum_sample,
                         values_from = -c(pin, sputum_sample),
                         names_glue = "{sputum_sample}_{.value}"
                         )
  View(wide_results)
  View(wide_results1)
#=========================================================#
#Create One Combined Dataset
#=========================================================#


#----------------------------------------------------------
#census with mfs
#----------------------------------------------------------
  census_mfs <- left_join(census_data, mfs_data, by = "pin")

#count to check if merge got everything from left data
  census_mfs |> 
   count(pin)
#----------------------------------------------------------
#with sputum
#----------------------------------------------------------
  mfs_sputum <- left_join(census_mfs, sputum_eligible, by = "pin")


#count to check if left got everything from left data
  mfs_sputum |> 
   count(pin)



#----------------------------------------------------------
#with Results
#----------------------------------------------------------
  combined_data <- left_join(mfs_sputum, wide_results, by = "pin")

#count to check if left got everything from left data
  combined_data |> 
   count(pin)

#Shorter way to join
  combined_data <- census_data |> 
    left_join(mfs_data, by ="pin") |> 
    left_join(sputum_eligible, by ="pin") |> 
    left_join(wide_results1,  by ="pin") 

#----------------------------------------------------------
#exploring my data
#----------------------------------------------------------

    glimpse(combined_data)
    str(combined_data)
    slice_head(combined_data)
    dim(combined_data)
    names(combined_data)




#=========================================================#
#Stanardise Variables
#=========================================================#

#----------------------------------------------------------
#Cleaning out date
#----------------------------------------------------------
   combined_data <-combined_data |> 
      mutate(
       combined_data = str_trim(census_date),
       census_date_clean = parse_date_time(census_date,
        orders = c("dmy", "mdy", "ymd")                                   
         ) |> 
          as.Date()
 )
#----------------------------------------------------------
#check what failed
#----------------------------------------------------------
    combined_data |> 
      filter(!is.na(census_date),is.na(census_date_clean)) |> 
        select(pin, census_date)

#========================================================#
#Define Derived Monitoring indicators
#========================================================#
  standardise <- combined_data |> 
        mutate (age_grp = case_when (census_age<=14 ~ "<15",
                           census_age>=15 & census_age<=17 ~ "15 - 17",
                           census_age>=18 & census_age<=24 ~ "18 - 24",
                           census_age>=25 & census_age<=29 ~ "25 - 29",
                           census_age>=30 & census_age<=39 ~ "30 - 39",
                           census_age>=40 & census_age<=49 ~ "40 - 49",
                           census_age>=50 & census_age<=59 ~ "50 - 59",
                           census_age>=60 ~ "60+",
                          TRUE ~NA_character_
   ),
   
#1] Enumeration
  enumerated = "yes",
     
#2] census Sex
  census_sex = factor (census_sex, levels = c(1, 2),
                    labels = c("Male", "Female")),
#3] Chest x-ray
  cxr_field_taken.y = factor(cxr_field_taken.y, levels = c(1, 2),
                         labels = c("Yes", "No")),
#4] Sputum eligiblity status
  sputum_eligible_status = factor(sputum_eligible_status, levels = c(1, 2, 8),
                  labels = c("Sputum eligible", "Not sputum eligible", "Pending")),

#5] census_consent
  census_consent = factor(census_consent, levels = c(1, 2, 3),
                        labels = c("Yes", "Not at home during enumeration", "Refused participation")),
#6] census_invited
  census_invited = factor(census_invited, levels = c(1, 2),
                        labels = c("Yes", "No")),
#7] census_eligible
  census_eligible = factor(census_eligible, levels = c(1, 2),
                        labels = c("Yes", "No")),

#8] census_assent
  census_assent = factor(census_assent, levels = c(1, 2, 3),
                        labels = c("Yes", "Not at home during enumeration", "Refused participation")),

#9] receptionin_consent
  reception_in_consent = factor(reception_in_consent, levels = c(1, 2),
                       labels = c("Yes", "Non")),

#10] sputum_eligible_status
  sputum_eligible_status = factor(sputum_eligible_status, levels = c(1, 2, 8),
                          labels = c("Sputum eligible", "Not sputum eligibl", "Pending")),

#11] reception_in_sex
  reception_in_sex = factor(reception_in_sex, levels = c(1, 2),
            labels = c("Male", "Female")),

#12] Symptoms
  across(
    c(symp_cough, symp_weightlost, symp_nightsweats, symp_chestpain, symp_fever),
      ~ factor(.x, levels =c(1, 2), 
      labels = c("Yes", "No"))),

#13] Container_issued
   across(
     c(sputum_container_given_S1, sputum_container_given_S2),
    ~ factor(.x, levels = c(1, 2), 
      labels = c("Yes", "No"))),

#14] Sputum collected
  across(
     c(sputum_field_done_S1, sputum_field_done_S2),
    ~ factor(.x, levels = c(1, 2, 4),
      labels = c("Sample provided", "Not provided", "Still to be collected"))),

#1] 5Quality of the sample
  across(
    c(gxp_sample_appearance_S1, gxp_sample_appearance_S1),
    ~ factor(.x, levels = c(1, 2, 3, 4, 5, 8),
           labels = c("Mucoid", "Salivary", "Watery", "Bloody", "Visible food particles", "Other")))

 ) |> 
 


 set_variable_labels(
  pin                       = "Participant unique identifier",
  census_age                = "Age in years at census",
  census_sex                = "Sex",
  census_eligible           = "Eligible to participate",
  census_invited            = "Invited to participate",
  census_consent            = "Participant consent",
  census_assent             = "Parental consent/assent",
  reception_in_date          = "Date participant attended reception",
  reception_in_consent      = "Consent recorded at reception",
  sputum_eligible_status    = "Sputum eligibility status",
  sputum_container_given_S1= "S1 container given",
  sputum_container_given_S2 = "S2 container given",
  sputum_field_done_S1      = "S1 sample provided",
  sputum_field_done_S2      = "S2 sample provided",
  gxp_sample_volume_S1      = "S1 sample volume",
  gxp_sample_volume_S2     = "S2 sample volume",
  gxp_sample_appearance_S1  = "S1 sample appearance",
  gxp_sample_appearance_S2  = "S2 sample appearance",
  gxp_test_result_S1        = "S1 GeneXpert result",
  gxp_test_result_S2       = "S2 GeneXpert result"
)





#=======================================================#
#Calculate process and Epi Indicators
#=======================================================#


#A participants pathway from being enumerated to TB results being recorded							
#process monitoring indicators	Numerator?	Denominator?	%				Overall, and
#1	enumerated	enumerated	-	-				Stratified by community, age, sex,….

    monitoring_indicators  <-  standardised|> 
      mutate(
  #enumerated
  enumerated = enumerated == "yes",
  
 # eligible= census_eligible=="yes",
  
  
#2	invited	invited	enumerated	%	num/deno (%)	 n (%)	

# invited=  census_invited =="yes",


#3	attended reception	attended reception	invited	

 attended = reception_in_av_pin=="1",


  #4	consented	consented	attended reception
  consented = reception_in_consent=="yes",
 
  #5	screened for TB symptoms	screened	consented	
  screened = if_any (c(symp_cough, symp_weightlost, symp_nightsweats, symp_chestpain, symp_fever),
   ~!is.na(.x)
  
  ),
  
  #6] cxr done
  cxr_field_done = !is.na(cxr_field_date),
  
  
  #7] sputum eligible
  sputum_eligible = sputum_eligible_status == "Sputum eligible",
  
  #8] container given
  s1_container_given = s1_sputum_container_given == "Yes",
  s2_container_given = s2_sputum_container_given == "Yes",
  
  #9] sample provided
  s1_sample_provided = s1_sputum_field_done == "Sample provided",
  s2_sample_provided = s2_sputum_field_done == "Sample provided",
  
  #10] volume and appearance recorded
  s1_volume_recorded = !is.na(s1_gxp_sample_volume),
  s2_volume_recorded = !is.na(s2_gxp_sample_volume),
  
  #11] volume okay
  s1_volume_ok = s1_gxp_sample_volume >= 1,
  s2_volume_ok = s2_gxp_sample_volume >= 1,
  
  #12] gxp processed
  s1_gxp_processed = !is.na(s1_gxp_test_date),
  s2_gxp_processed = !is.na(s2_gxp_test_date),
  
  #13] result recorded
  s1_result_recorded = !is.na(s1_gxp_test_result_txt),
  s2_result_recorded = !is.na(s2_gxp_test_result_txt)
  
  )







#===================================================#
#Identify records breaking the expected process
#====================================================#


output <- monitoring_indicators |> 
  summarise(
    #Enumerated
    enumerated_num = sum(enumerated, na.rm = TRUE),
    #Deno
    eligible_deno = sum(enumerated, na.rm = TRUE),
    #percentage
    pct_enumerated = 100 * enumerated_num / eligible_deno,
    
    
    #Invited
    invited_num = sum(invited, na.rm = TRUE),
    #Deno
    invited_deno = sum(eligible, na.rm = TRUE),
    #percentage
    pct_invited = 100 * invited_deno / invited_deno,
    
    #Attended
    attended_num = sum(attended, na.rm = TRUE),
    #Deno
    attended_deno = sum(invited, na.rm = TRUE),
    #percentage
    pct_attended = 100 * attended_num / attended_deno,
    
    #consented
    consented_num = sum(consented, na.rm = TRUE),
    #Deno
    consented_deno = sum(attended, na.rm = TRUE),
    #percentage
    pct_consented = 100 * consented_num  / consented_deno,
    
    #screened
    screened_num = sum(screened, na.rm = TRUE),
    #Deno
    screened_deno = sum(consented, na.rm = TRUE),
    #percentage
    pct_screened = 100 * screened_num  / screened_deno,
    
    #Xray Done
    cxr_done_num = sum(cxr_field_done, na.rm = TRUE),
    #Deno
    cxr_done_deno = sum(screened, na.rm = TRUE),
    #percentage
    pct_cxr_done= 100 * cxr_done_num  / cxr_done_deno,
    
    
    #Sputum eligible
    sputum_eligible_num = sum(sputum_eligible, na.rm = TRUE),
    #Deno
    sputum_eligible_deno = sum(cxr_field_done, na.rm = TRUE),
    #percentage
    pct_sputum_eligible = 100 *  sputum_eligible_num  / sputum_eligible_deno,
    
    
    #percentage Function
    percnt1 <- function(num, deno){
      100*(num/deno)
    },
    percnt1(12,23)

    #percentage Function2
    percnt2 <- function(num, deno){
      paste0(
        num,
        " (",
        round(100*num/deno,1),
        "%")
 }  
      
      
      #percentage Function3
      percent3 <- function(num, deno){
        if_else(
          is.na(deno) | dseno==0, #condition
          paste0(num, "NA"))  #
        
        paste0(
          num,
          " (",
          round( 100*num/deno,1),
          "%)"
        )
    }
percent2(362, 2465),
percent2(2465, 0),
percent2(362, NA)
)
      (100*num/deno)
    
    
    percent (10, 100)
    
 process_table <- function(combined_data, group_vars = character(0)) {
   data|>
     group_by(across(all_of(group_vars))) |>
     summerise(
       enumerated = n(),
       eligible = sum(census_eligible, na.rm = TRUE),
       invited = sum(invited, na.rm = TRUE),
       attended_reception = sum(attended, na.rm = TRUE),
       consented  = sum(invited, na.rm = TRUE),
       screened = sum(screened, na.rm = TRUE),
       sputum_eligible  = sum(sputum_eligible, na.rm = TRUE),
       .groups = "drop"
     )
 }  
 
 
 process_table(monitoring_indicators)
  group_vars = "pin_community_code"
 
    # ============================================================================
    # 8. IDENTIFY RECORDS BREAKING EXPECTED PROCESS FLOWS
    # ============================================================================
    # Functions ( select and filter)
    
    #1 Eligible but not invited
    
    # Include, community, census_block, date, RA,comment
    eligible_not_invited <- monitoring_indicators |> 
      filter(eligible == 1 & invited!=1) |>
      select(census_date, pin_community_code,
             census_block_number, census_sex) |>
      mutate(
        add_a_reason_here = " "
      )
    
    #2 consented( or show up at MFS) but were not screened
    #community, census_block, date, consent,
    
    consented_not_screened <- monitoring_indicators |> 
      filter(consented == 1 & screened!=1) |> 
      select(census_date, pin_community_code,
             census_block_number, census_sex, census_consent) |>
      mutate(
        add_a_reason_here = " "
      ) 
    
    #3 Sputum eligible but did not provide sputum
    sputum_elig_not_provided <- monitoring_indicators |> 
      filter ((sputum_eligible==1 & s1_sample_provide!=1) |> 
                (sputum_eligible==1 & s2_sample_provide!=1)) |> 
      select(reception_in_date, pin_community_code, census_sex,
             s1_sputum_container_given, s1_sputum_field_done,
             s2_sputum_container_given, s2_sputum_field_done) |>
      mutate(
        add_a_reason_here = " "
      ) 
    
    
    #4 sputum not recieved
    
    
    #5 Quality of the sputum not optimum
    

#Convert to long


#====================================================#
#Export Records to resolve
#====================================================#





#===================================================#
#Produce Summary Indicators
#====================================================#