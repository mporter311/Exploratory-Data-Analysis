# Data Transformation
library(nycflights13)
library(tidyverse)

# dplyr Basics
flights <- nycflights13::flights

# Working with Rows
# filter()
flights_filtered <- flights |> filter(dep_delay > 120)

# Additional Example:
# Flights that departed on Janurary 1
flights_jan1 <- flights |> filter(month == 1 & day == 1)

# Flights that departed in January or February
flights_jan_feb <- flights |> filter(month %in% c(1, 2))

# arrange()
fights_arranged <- flights |> arrange(desc(dep_delay))

# Additional Examples
# Arrange by year, month, day, and departure time
flights_arranged_time <- flights |> arrange(year, month, day, dep_time)

# distinct()
unique_flights <- flights |> distinct(origin, dest, .keep_all = TRUE)

# Working with columns
# mutate()
flights_mutated <- flights |> 