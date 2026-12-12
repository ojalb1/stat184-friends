# Analysis

# uploading data
sleep_data <- read.csv(file.choose())

# loading tidyverse package
library(tidyverse)

glimpse(sleep_data)

# checking dimensions
dim(sleep_data)

# checking for missing values
colSums(is.na(sleep_data))


# here I am finding the avg sleep hours, sd, and # of people grouped by chronotype
sleep_data %>%
  group_by(chronotype) %>%
  summarise(
    average_sleep = mean(total_sleep_hours),
    sd_sleep = sd(total_sleep_hours),
    number_of_people = n()
  )

# here I am finding the avg sleep hours, sd, and # of people grouped by primary bedtime app
sleep_data %>%
  group_by(primary_bedtime_app) %>%
  summarise(
    average_sleep = mean(total_sleep_hours),
    sd_sleep = sd(total_sleep_hours),
    number_of_people = n()
  )


# here I am finding the avg sleep hours, sd, and # of people grouped by blue light filter use
sleep_data %>%
  group_by(blue_light_filter_active) %>%
  summarise(
    average_sleep = mean(total_sleep_hours),
    sd_sleep = sd(total_sleep_hours),
    number_of_people = n()
  )

# one way ANOVA to find p-value and confidence intervals (chronotype)
chronotype_test <- aov(
  total_sleep_hours ~ chronotype,
  data = sleep_data
)

# p-value
summary(chronotype_test)
# intervals
TukeyHSD(chronotype_test)


# one way ANOVA to find p-value and confidence intervals (bedtime apps)
app_test <- aov(
  total_sleep_hours ~ primary_bedtime_app,
  data = sleep_data
)

#p-value
summary(app_test)
#intervals 
TukeyHSD(app_test)

#blue light t-test
blue_light_test <- t.test(
  total_sleep_hours ~ blue_light_filter_active,
  data = sleep_data,
  conf.level = 0.95
)

# finding p-value and intervals
blue_light_test


