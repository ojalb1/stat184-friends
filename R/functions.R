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