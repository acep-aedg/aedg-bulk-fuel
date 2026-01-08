clean_cols <- function(
  input_filepath,
  output_filepath
) {

  df <- read_csv(input_filepath)

  cols_to_drop <- c(
    'ObjectID'
  )

  df_drop_cols <- df %>%
    select(-any_of(cols_to_drop))

  df_clean_cols <- janitor::clean_names(df_drop_cols)

  ouput_dir <- dirname(output_filepath)
  if (!dir.exists(ouput_dir)) dir.create(ouput_dir, recursive = TRUE, showWarnings = FALSE)

  write_csv(df_clean_cols, output_filepath)

}


