#---------------------------------------------------------------------#
# 5] STANDARDISE VARIABLES
#---------------------------------------------------------------------#
#1] Dealing with dates
combined_data <- combined_data |>
  mutate(
    census_date = str_trim(census_date),
    census_date_clean = parse_date_time(
      census_date,
      orders = c("dmy", "mdy", "ymd")
    ) |>
      as.Date()
  )
#check what failed
combined_data |>  
  filter(!is.na(census_date),is.na(census_date_clean)) |>  
  select(pin,census_date)

# lets standardise the variables now after dealing with the dates

standardised_data <- combined_data %>%
  mutate(
    #1] creating a variable called age group
    census_age_grp = case_when(
      census_age < 15 ~ "<15",
      census_age >= 15 & census_age <= 17 ~ "15 - 17",
      census_age >= 18 & census_age <= 24 ~ "18 - 24",
      census_age >= 25 & census_age <= 29 ~ "25 - 29",
      census_age >= 30 & census_age <= 39 ~ "30 - 39",
      census_age >= 40 & census_age <= 49 ~ "40 - 49",
      census_age >= 50 & census_age <= 59 ~ "50 - 59",
      census_age >= 60 ~ "60+",
      TRUE ~ NA_character_
    ),
  
    #2]census sex
    census_sex = factor(census_sex, levels = c(1, 2),
                        labels = c("Male", "Female")),
  
    #3]census eligibility
    census_eligible = factor(census_eligible, levels = c(1, 2),
                             labels = c("Yes", "No")),
    
    #4]census invited
    census_invited = factor(census_invited, levels = c(1, 2),
                            labels = c("Yes", "No")),
    
    #5]census consent
    census_consent = factor(census_consent, levels = c(1, 2, 3),
                            labels = c("Yes", "Not at home", "Refused")),
    #6]census assent
    census_assent = factor(census_assent, levels = c(1, 2, 3),
                           labels = c("Yes", "Not at home", "Refused")),
   
    #7]reception in consent
    reception_in_consent = factor(reception_in_consent, levels = c(1, 2),
                                 labels = c("Yes", "No")),
    
    #8] TB symptoms
    across(
      c(symp_cough, symp_fever, symp_chestpain,
        symp_nightsweats, symp_weightlost),
      ~ factor(.x, levels = c(1, 2), labels = c("Yes", "No"))
    ),
  
    
    #9] Chest x-ray
    cxr_field_taken = factor(cxr_field_taken.x, levels = c(1, 2),
                             labels = c("Yes", "No")),
  
    #10] Sputum eligiblity status
    sputum_eligible_status = factor(
      sputum_eligible_status,
      levels = c(1, 2, 8),
      labels = c("Sputum eligible", "Not sputum eligible", "Pending")),
  
    
    #11] Container issued
    across(
      c(S1_sputum_container_given, S2_sputum_container_given),
      ~ factor(.x, levels = c(1, 2), labels = c("Yes", "No"))),
    
    #12] Sputum collected
    across(
      c(S1_sputum_field_done, S2_sputum_field_done),
      ~ factor(.x, levels = c(1, 2, 4),
               labels = c("Sample provided",
                          "Not provided",
                       "Still to be collected"))),
   
    # 13] Quality of the sample
    across(
      c(S1_gxp_sample_appearance, S2_gxp_sample_appearance),
      ~ factor(.x, levels = c(1, 2, 3, 4, 5, 8),
               labels = c("Mucoid", "Salivary", "Watery",
                          "Bloody", "Visible food particles", "Other")))
  ) |> 
    
    #---------------------------------------------------------------------#
    # 6] DEFINE DERIVED MONITORING INDICATORS
    #---------------------------------------------------------------------#
    # Before we define these, lets define participant pathway indicators,
    # This is the discussion we did during the other day
    
    monitoring_indicators <- standardised_data |>
      mutate(
        #1] enumerated
        enumerated = enumerated=="Yes",
  
        #2] invited
        invited = census_invited =="Yes",
        
        #3]Attended reception
        attended = reception_in_av_pin ==1,
        
        #4] consented
        consented = reception_in_consent == "Yes",
        
        #5] screened for TB symptoms
        # screened = !is.na(symp_date),
        
        screened = if_any(c(symp_cough, symp_fever, symp_chestpain,
                            symp_nightsweats, symp_weightlost),
                          ~ !is.na(.x)
        ),
        
        #6] cxr done
        cxr_field_done = !is.na(cxr_field_date),
        
        #7] sputum eligible
        sputum_eligible = sputum_eligible_status == "Sputum eligible",
        
        #9] container given
        s1_container_given = s1_sputum_container_given == "Yes",
        s2_container_given = s2_sputum_container_given == "Yes",
        
        #10] sample provided
        s1_sample_provided = s1_sputum_field_done == "Sample provided",
        s2_sample_provided = s2_sputum_field_done == "Sample provided",
        
        #11] volume and appearance recorded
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
    