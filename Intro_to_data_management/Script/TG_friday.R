#---------------------------------------------------------------------#
# 7] CALCULATE PROCESS AND EPI INDICATORS
#---------------------------------------------------------------------#
output <- monitoring_indicators |>
  summarise(
    #1] Enumerated
    #---------------
    #Numerator
    enumerated_num = sum(enumerated, na.rm = TRUE),
    #Denominator
    enumerated_deno = sum(enumerated, na.rm = TRUE),
    #percentage
    pct_enumerated = 100 * enumerated_num / enumerated_deno,
    
    #2] Invited
    #---------------
    #Numerator
    invited_num = sum(invited, na.rm = TRUE),
    #Denominator
    invited_deno = sum(eligible, na.rm = TRUE),
    #percentage
    pct_invited = 100 * invited_num / invited_deno,
    
    #3] attended reception
    #----------------------
    #Numerator
    attended_num = sum(attended, na.rm = TRUE),
    #Denominator
    attended_deno = sum(invited, na.rm = TRUE),
    #percentage
    pct_attended = 100 * attended_num / attended_deno,
    
    #2] consented
    #------------
    #Numerator
    consented_num = sum(consented, na.rm = TRUE),
    #Denominator
    consented_deno = sum(attended, na.rm = TRUE),
    #percentage
    pct_consented = 100 * consented_num / consented_deno,
    
    # screened for TB symptoms
    #----------------------------
    #Numerator
    screened_num = sum(screened, na.rm = TRUE),
    #Denominator
    screened_deno = sum(consented, na.rm = TRUE),
    #percentage
    pct_screened = 100 * screened_num / screened_deno,
    
    # cxr done
    #----------------------------
    #Numerator
    cxr_done_num = sum(cxr_field_done, na.rm = TRUE),
    #Denominator
    cxr_done_deno = sum(consented, na.rm = TRUE),
    #percentage
    pct_cxr_done = 100 * cxr_done_num / cxr_done_deno,
    
    # sputum eligible among those who had cxr done
    # and or screened for TB symptoms
    #---------------------------------------------
    #Numerator
    sputum_elig_num1 = sum(sputum_eligible, na.rm = TRUE),
    #Denominator
    sputum_elig_deno1 = sum(symp_cxr_done, na.rm = TRUE),
    #percentage
    pct_sputum_elig1 = 100 * sputum_elig_num1 / sputum_elig_deno1,
    
    # sputum eligible among those who consented
    #---------------------------------------
    #Numerator
    sputum_elig_num2 = sum(sputum_eligible, na.rm = TRUE),
    #Denominator
    sputum_elig_deno2 = sum(consented, na.rm = TRUE),
    #percentage
    pct_sputum_elig2 = 100 * sputum_elig_num2 / sputum_elig_deno2,
    
    # container given
    #----------------------------
    # S1]
    #Numerator
    container_given_num1 = sum(s1_container_given, na.rm = TRUE),
    #Denominator
    container_given_deno1 = sum(sputum_eligible, na.rm = TRUE),
    #percentage
    pct_container_given1 = 100 * container_given_num1 /container_given_deno1,
    
    # S2]
    #Numerator
    container_given_num2 = sum(s2_container_given, na.rm = TRUE),
    #Denominator
    container_given_deno2 = sum(sputum_eligible, na.rm = TRUE),
    #percentage
    pct_container_given2 = 100 * container_given_num2 /container_given_deno2,
    
    # sample provided
    #----------------------------
    # S1]
    #Numerator
    sample_provided_num1 = sum(s1_sample_provided, na.rm = TRUE),
    #Denominator
    sample_provided_deno1 = sum(s1_container_given, na.rm = TRUE),
    #percentage
    pct_sample_provided1 = 100 * sample_provided_num1 /sample_provided_deno1,
    
    # S2]
    #Numerator
    sample_provided_num2 = sum(s2_sample_provided, na.rm = TRUE),
    #Denominator
    sample_provided_deno2 = sum(s2_container_given, na.rm = TRUE),
    #percentage
    pct_sample_provided2 = 100 * sample_provided_num2 /sample_provided_deno2,
    
    # volume and or appearance recorded
    #----------------------------------
    # S1]
    #Numerator
    vol_app_recorded_num1 = sum(s1_app_vol_recorded, na.rm = TRUE),
    #Denominator
    vol_app_recorded_deno1 = sum(s1_sample_provided, na.rm = TRUE),
    #percentage
    pct_vol_app_recorded1 = 100 * vol_app_recorded_num1 /vol_app_recorded_deno1,
    
    # S2]
    #Numerator
    vol_app_recorded_num2 = sum(s2_app_vol_recorded, na.rm = TRUE),
    #Denominator
    vol_app_recorded_deno2 = sum(s2_sample_provided, na.rm = TRUE),
    #percentage
    pct_vol_app_recorded2 = 100 * vol_app_recorded_num2 /vol_app_recorded_deno2,
    
    # gxp processed
    #----------------------------
    # S1]
    #Numerator
    gxp_processed_num1 = sum(s1_gxp_processed, na.rm = TRUE),
    #Denominator
    gxp_processed_deno1 = sum(s1_sample_provided, na.rm = TRUE),
    #percentage
    pct_gxp_processed1 = 100 * gxp_processed_num1 /gxp_processed_deno1,
    
    # S2]
    #Numerator
    gxp_processed_num2 = sum(s2_gxp_processed, na.rm = TRUE),
    #Denominator
    gxp_processed_deno2 = sum(s2_sample_provided, na.rm = TRUE),
    #percentage
    pct_gxp_processed2 = 100 * gxp_processed_num2 /gxp_processed_deno2,
    
    # result recorded
    #----------------------------
    # S1]
    #Numerator
    result_recorded_num1 = sum(s1_result_recorded, na.rm = TRUE),
    #Denominator
    result_recorded_deno1 = sum(s1_gxp_processed, na.rm = TRUE),
    #percentage
    pct_gxp_result_recorded1 = 100 * result_recorded_num1 /result_recorded_deno1,
    
    # S2]
    #Numerator
    result_recorded_num2 = sum(s2_result_recorded, na.rm = TRUE),
    #Denominator
    result_recorded_deno2 = sum(s2_gxp_processed, na.rm = TRUE),
    #percentage
    pct_gxp_result_recorded2 = 100 * result_recorded_num2 /result_recorded_deno2,
    
  )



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

