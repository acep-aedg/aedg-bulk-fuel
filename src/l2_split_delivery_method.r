split_delivery_method <- function(
  input_filepath,
  output_filepath
) {

  df <- read_csv(input_filepath)

  df_split <- df %>%
    mutate(
      delivery_method_lower = str_to_lower(delivery_method), # first, convert all strings to lower
      barge_delivery = str_detect(delivery_method_lower, "barge"),
      plane_delivery = str_detect(delivery_method_lower, "plane"),
      road_delivery = str_detect(delivery_method_lower, "road"),
      .after = delivery_method
    ) %>%
    verify(!(barge_delivery == F & plane_delivery == F & road_delivery == F))

  df_clean <- df_split %>%
    select(-any_of(c(
      "delivery_method",
      "delivery_method_lower"
    )))
  
  ouput_dir <- dirname(output_filepath)
  if (!dir.exists(ouput_dir)) dir.create(ouput_dir, recursive = TRUE, showWarnings = FALSE)

  write_csv(df_clean, output_filepath)
  
}
