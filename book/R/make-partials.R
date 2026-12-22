# Build book partials

#== load the package ==
library(purrr)

#== script for each partial ==
scripts <- data.frame(
  script = c(
    "01_telemetry.qmd",
    "02_forensic_technology.qmd"
  ),
  partial = c(
    "_telemetry.qmd",
    "_forensic.qmd"
  )
)

#== drop YAML header + write partial ==
scripts %>%
  purrr::pwalk(
    function(script, partial) {
      lines <- readLines(
        here::here(
          "scripts",
          script
        )
      )
      yaml_end <- which(
        lines == "---"
      )[2]
      writeLines(
        lines[
          (yaml_end + 1):length(lines)
        ],
        here::here(
          "book",
          partial
        )
      )
    }
  )
