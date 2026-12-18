# Functions for the STAT 184 sleep project

# summarise_sleep(): takes the cleaned sleep data and one grouping column
# (unquoted, e.g. chronotype); returns one row per group with the number of
# people and the mean and standard deviation of total sleep hours.
summarise_sleep <- function(data, group_var) {
  data |>
    group_by({{ group_var }}) |>
    summarise(
      n = n(),
      mean_sleep = mean(total_sleep_hours),
      sd_sleep = sd(total_sleep_hours),
      .groups = "drop"
    )
}


# format_p(): takes a p-value (a number) and returns it as text for the
# report, e.g. "p < 0.001" or "p = 0.023".
format_p <- function(p_value) {
  if (p_value < 0.001) {
    "p < 0.001"
  } else {
    paste("p =", round(p_value, 3))
  }
}

