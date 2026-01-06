library(tidyverse)
library(readxl)

source(file = 'R/xlsx_to_csv.r')


xlsx_to_csv(
  input_filepath = 'data/l0/l0_bulk_fuel_survey.xlsx',
  output_filepath = 'data/l1/l1_bulk_fuel_assessment.csv',
  sheet_name = 'Bulk_Fuel_Assessment'
)

xlsx_to_csv(
  input_filepath = 'data/l0/l0_bulk_fuel_survey.xlsx',
  output_filepath = 'data/l1/l1_tanks.csv',
  sheet_name = 'tank'
)
