#------------------------------#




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
  lubridate,
  writexl,    # export data to Excel
  flextable,  # create formatted tables
  officer,
  dplyr# export formatted tables to Word
) 






#=========================================================#
#Create Working Folder
#=========================================================#






#=========================================================#
#Import Dataset
#=========================================================#





#=========================================================#
#Create One Combined Dataset
#=========================================================#




#=========================================================#
#Stanardise Variables
#=========================================================#






#========================================================#
#Define Derived Monitoring indicators
#========================================================#






#=======================================================#
#Calculate process and Epi Indicators
#=======================================================#





#===================================================#
#Identify records breaking the expected process
#====================================================#






#====================================================#
#Export Records to resolve
#====================================================#





#===================================================#
#Produce Summary Indicators
#====================================================#