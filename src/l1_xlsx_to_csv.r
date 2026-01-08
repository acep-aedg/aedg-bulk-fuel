xlsx_to_csv <- function(
  input_filepath,
  output_filepath,
  sheet_name
) {

  df <- read_xlsx(path = input_filepath, sheet = sheet_name) %>%
    mutate(across(where(is.character), ~ str_replace_all(.x, "[\r\n]+", " ")))

  ouput_dir <- dirname(output_filepath)
  if (!dir.exists(ouput_dir)) dir.create(ouput_dir, recursive = TRUE, showWarnings = FALSE)
  
  write_csv(df, output_filepath)
  
}