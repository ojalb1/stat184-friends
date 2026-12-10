library(tidyverse)

# Summary statistics table: Mean sleep hours, median sleep hours, minimum and maximum, standard deviation
summary(bedtime_screentime_sleep_debt$total_sleep_hours)
# sd(bedtime_screentime_sleep_debt$total_sleep_hours)

# Histogram of sleep hours
bedtime_screentime_sleep_debt$total_sleep_hours <-
  as.numeric(bedtime_screentime_sleep_debt$total_sleep_hours)

ggplot(data=bedtime_screentime_sleep_debt, aes(x = total_sleep_hours)) +
  geom_histogram(binwidth = 0.5, fill = "skyblue") + 
  #theme_minimal() 
  labs(
  title = "",
  x = "Total Sleep Hours",
  y = "Count")
 
# Boxplots for each variable 
ggplot(bedtime_screentime_sleep_debt, aes(x = chronotype, y = total_sleep_hours)) +
  geom_boxplot(fill = "lightblue")
ggplot(bedtime_screentime_sleep_debt, aes(x = primary_bedtime_app, y = total_sleep_hours)) +
  geom_boxplot(fill = "lightblue")
ggplot(bedtime_screentime_sleep_debt, aes(x = factor(blue_light_filter_active),y = total_sleep_hours)) +
  geom_boxplot(fill = "lightblue")

# Mean for each group for each variable 
bedtime_screentime_sleep_debt %>%
  group_by(chronotype) %>%
    summarise(MeanSleep = mean(total_sleep_hours))

bedtime_screentime_sleep_debt %>%
  group_by(primary_bedtime_app) %>%
  summarise(MeanSleep = mean(total_sleep_hours))

bedtime_screentime_sleep_debt %>%
  group_by(blue_light_filter_active) %>%
  summarise(MeanSleep = mean(total_sleep_hours))


