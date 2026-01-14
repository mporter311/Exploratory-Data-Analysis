# Chapter 6. Workflow: Scripts and Projects
# R Code Examples

#   Hadley Wickham, Mine Çetinkaya-Rundel, Garrett Grolemund (2023).
#   R for Data Science: Import, Tidy, Transform, Visualize, and Model Data, 2nd Edition.
#   O'Reilly Media, Inc.

# Scripts

# Running Code
library(dplyr)
library(nycflights13)
not_cancelled <- flights %>%
  filter(!is.na(dep_delay), !is.na(arr_delay))
not_cancelled %>%
  group_by(year, month, day) %>%
  summarize(mean = mean(dep_delay))

# RStudio Diagnostics
# (No specific R code example provided in this section)

# Saving and Naming
# (No specific R code example provided in this section)

# Projects

# What Is the Source of Truth?
# (No specific R code example provided in this section)

# Where Does Your Analysis Live?
getwd()
#> [1] "/Users/hadley/Documents/r4ds"

# RStudio Projects
library(tidyverse)
ggplot(diamonds, aes(x = carat, y = price)) + 
  geom_hex()
ggsave("diamonds.png")
write_csv(diamonds, "data/diamonds.csv")

# Relative and Absolute Paths
# (No specific R code example provided in this section)

# Exercises
# (No specific R code example provided in this section)