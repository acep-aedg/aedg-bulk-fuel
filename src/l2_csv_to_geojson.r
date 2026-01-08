csv_to_geojson <- function(
  input_filepath,
  output_filepath
) {

  df <- read_csv(input_filepath)

  gdf <- st_as_sf(df, coords = c('x','y'), crs = 4326)

  ouput_dir <- dirname(output_filepath)
  if (!dir.exists(ouput_dir)) dir.create(ouput_dir, recursive = TRUE, showWarnings = FALSE)

  st_write(gdf, dsn = output_filepath, driver = 'GeoJSON')

}