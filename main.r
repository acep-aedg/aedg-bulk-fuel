library(tidyverse)
library(readxl)
library(janitor)
library(sf)
library(assertr)

source(file = 'src/l1_xlsx_to_csv.r')
source(file = 'src/l2_clean_cols.r')
source(file = 'src/l2_csv_to_geojson.r')
source(file = 'src/l2_split_delivery_method.r')

if (dir.exists("data/l1")) unlink("data/l1", recursive = TRUE)
if (dir.exists("data/l2")) unlink("data/l2", recursive = TRUE)

dir.create("data/l1", recursive = TRUE)
dir.create("data/l2", recursive = TRUE)

xlsx_to_csv(
  input_filepath = 'data/l0/l0_bulk_fuel_survey.xlsx',
  output_filepath = 'data/l1/l1_bulk_fuel_facilities.csv',
  sheet_name = 'Bulk_Fuel_Assessment'
)

xlsx_to_csv(
  input_filepath = 'data/l0/l0_bulk_fuel_survey.xlsx',
  output_filepath = 'data/l1/l1_bulk_fuel_tanks.csv',
  sheet_name = 'tank'
)

clean_cols(
  input_filepath = 'data/l1/l1_bulk_fuel_facilities.csv',
  output_filepath = 'data/l2/l2a_bulk_fuel_facilities.csv'
)

split_delivery_method(
  input_filepath = 'data/l2/l2a_bulk_fuel_facilities.csv',
  output_filepath = 'data/l2/l2b_bulk_fuel_facilities.csv'
)

clean_cols(
  input_filepath = 'data/l1/l1_bulk_fuel_tanks.csv',
  output_filepath = 'data/l2/l2_bulk_fuel_tanks.csv'
)

csv_to_geojson(
  input_filepath = 'data/l2/l2b_bulk_fuel_facilities.csv',
  output_filepath = 'data/l2/l2b_bulk_fuel_facilities.geojson'
)
