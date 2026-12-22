#=== ggplot-best-practice ===
# Set a reusable theme for consistent text styling.
#===============================
#== custom theme ==
ggplot_theme <- theme(
  #== title ==
  plot.title = element_text(
    hjust = 0.5,
    face = "bold",
    size = 18
  ),
  #== subtitle ==
  plot.subtitle = element_text(
    hjust = 0.5,
    size = 14
  ),
  #== caption ==
  plot.caption = element_text(
    hjust = 1,
    size = 10,
    color = "gray"
  ),
  axis.title.x = element_text(
    margin = margin(
      t = 15
    )
  )
)

#=== load data sources ===
# Create a function to load the raw files and confirm row counts.
#===============================
#== function computation ==
load_raw_data <- function(
  telemetry_path = here::here(
    "data",
    "daikibo-telemetry-data.json"
  ),
  equality_path = here::here(
    "data",
    "task_5_equality_table.xlsx"
  ),
  telemetry_rows = 160704,
  equality_rows = 37
) {
  #== main function message ==
  cat("All raw datasets have been loaded.\n")

  #== telemetry file ==
  telemetry_raw <- jsonlite::fromJSON(
    telemetry_path,
    flatten = TRUE
  )

  #== verify record amount and stop loading if incorrect ==
  if (!is.na(telemetry_rows)) {
    stopifnot(
      "Telemetry row count changed" = nrow(
        telemetry_raw
      ) ==
        telemetry_rows
    )
  }

  #== equality file ==
  equality_raw <- readxl::read_excel(equality_path)
  #== verify amount and stop if incorrect ==
  stopifnot(
    "Equality table row count changed" = nrow(
      equality_raw
    ) ==
      equality_rows
  )

  #== return both datasets together in a list ==
  return(
    list(
      telemetry = telemetry_raw,
      equality = equality_raw
    )
  )
}

#=== display columns ===
# Create a function to list the dataset columns.
#===============================

#== column display function ==
column_list <- function(...) {
  # (Simply Statistics, 2011)
  #== collect passed datasets ==
  datasets <- list(...)

  #== capture typed object names ==
  args <- substitute(
    list(...)
  )

  #== names to text ==
  text_names <- sapply(
    args[-1],
    deparse
  )

  #== build column name list ==
  # (Prabhakaran, 2026)
  names(datasets) <- paste0(
    text_names,
    "_list"
  )

  #== extract dataset columns ==
  # (Anderson, n.d.)
  column_names <- lapply(
    datasets,
    names
  )

  #== view results ==
  cat("All datasets returned.\n")

  #== return all dataset columns ==
  return(
    column_names
  )
}


#=== normalize fields with periods ===
# Create a function to text normalize period-separated variables
#===============================

#== function computation ==
process_dataframe <- function(dataset) {
  dataset %>%
    rename_with(
      ~ .x %>%

        #== periods to underscores ==
        gsub(
          ".",
          "_",
          x = .,
          fixed = TRUE
        ) %>%

        #== spaces to underscores ==
        gsub(
          " ",
          "_",
          x = .,
          fixed = TRUE
        ) %>%

        #== split camelCase ==
        gsub(
          "([a-z])([A-Z])",
          "\\1_\\2",
          x = .
        ) %>%

        #== all lowercase ==
        tolower()
    )
}
