# Chapter 13. Numbers
# R Code Examples

#   Hadley Wickham, Mine Çetinkaya-Rundel, Garrett Grolemund (2023).
#   R for Data Science: Import, Tidy, Transform, Visualize, and Model Data, 2nd Edition.
#   O'Reilly Media, Inc.

# Establish Prerequisites
library(tidyverse) # For using tidyverse functions like mutate() and filter() [1]
library(nycflights13) # For using the nycflights13 dataset [1]

# 13.2 Making numbers

# Example of parsing strings into doubles
x <- c("1.2", "5.6", "1e3") # Create a character vector representing numbers
parse_double(x) # Convert the character vector to a numeric vector (doubles)
# This example demonstrates how to convert character strings that represent standard decimal or scientific notation numbers into R's double (numeric) type.

# Example of parsing strings containing non-numeric text into numbers
x <- c("$1,234", "USD 3,513", "59%") # Create a character vector with currency and percentage strings
parse_number(x) # Extract the numeric part from the strings, ignoring the non-numeric characters
# This example shows how parse_number() can be used to extract numeric values from strings that also contain symbols, currency codes, or percentage signs.

# 13.3 Counts

# Example of counting occurrences of a variable
flights |> count(dest) # Count the number of flights to each destination
# This example uses the count() function to quickly determine the frequency of each unique value in the 'dest' column of the 'flights' dataset.

# Example of counting occurrences and sorting by count
flights |> count(dest, sort = TRUE) # Count flights to each destination and arrange in descending order of count
# This example builds on the previous one by adding the sort = TRUE argument, which arranges the resulting tibble so that the most frequent destinations appear first.

# Example of counting occurrences using group_by() and summarize()
flights |>
  group_by(dest) |>
  summarize(n = n(),
            delay = mean(arr_delay, na.rm = TRUE)) # Group flights by destination, then count the number of flights (n()) and calculate the average arrival delay for each
# This example shows how to achieve the same counting of destinations as count() but with the added flexibility of calculating other summary statistics (like the mean arrival delay) simultaneously.

# Example of counting distinct values
flights |>
  group_by(dest) |>
  summarize(carriers = n_distinct(carrier)) |>
  arrange(desc(carriers)) # Group flights by destination, count the number of unique carriers serving each destination, and then arrange by the number of carriers in descending order
# This example uses n_distinct() to count the number of unique values in the 'carrier' column for each 'dest', allowing us to see which destinations are served by the most different airlines.

# Example of a weighted count using summarize() and sum()
flights |>
  group_by(tailnum) |>
  summarize(miles = sum(distance)) # Group flights by tail number and calculate the total distance flown by each plane
# This example demonstrates how to perform a weighted count by grouping flights by the plane's tail number and then summing the 'distance' for each group, effectively counting the total miles flown by each plane.

# Example of a weighted count using count() with the wt argument
flights |> count(tailnum, wt = distance) # Count the total distance flown by each plane (tailnum)
# This example shows a more concise way to perform a weighted count using the count() function with the wt argument, achieving the same result as the previous example.

# Example of counting missing values (cancelled flights)
flights |>
  group_by(dest) |>
  summarize(n_cancelled = sum(is.na(dep_time))) # Group flights by destination and count the number of flights with a missing departure time (NA), which indicates cancellation
# This example shows how to count missing values within a group by using sum(is.na(variable)), which treats TRUE (NA) as 1 and FALSE as 0, thus summing the occurrences of missing values.

# 13.4 Numeric transformations

# 13.4.1 Arithmetic and recycling rules

# Example of arithmetic with a numeric vector and a single number
x <- c(1, 2, 10, 20) # Create a numeric vector
x / 5 # Divide each element of the vector by 5
# This example illustrates the recycling rule in R, where a shorter vector (here, the single number 5) is automatically repeated to match the length of the longer vector (x) during arithmetic operations.

# Example of arithmetic with two vectors of different lengths (multiple of each other)
x * c(1, 2) # Multiply elements of x by the corresponding elements of c(1, 2), with recycling
# This example shows recycling where the shorter vector c(1, 2) is repeated to match the length of x, resulting in element-wise multiplication: 1*1, 2*2, 10*1, 20*2.

# Example of arithmetic with two vectors of different lengths (not a multiple)
x * c(1, 2, 3) # Multiply elements of x by the corresponding elements of c(1, 2, 3), with recycling and a warning
# This example demonstrates recycling when the length of the longer vector is not a multiple of the shorter vector's length, which R performs but typically issues a warning about.

# Example of unintended filtering with logical comparisons and recycling
flights |> filter(month == c(1, 2)) # Filter flights where the month in odd rows is 1 and in even rows is 2 due to recycling
# This example highlights a potential pitfall of R's recycling rules in logical comparisons within filter(). It shows that when comparing a column to a vector of a different length, the shorter vector is recycled, which can lead to unexpected filtering results without an error message if the longer vector's length is even.

# 13.4.2 Minimum and maximum

# Example using pmin() and pmax() to find the row-wise minimum and maximum
df <- tribble(
  ~x, ~y,
  1, 3,
  5, 2,
  7, NA,
) # Create a tibble with two numeric columns
df |>
  mutate(
    min = pmin(x, y, na.rm = TRUE), # Find the minimum value between x and y for each row, ignoring NA
    max = pmax(x, y, na.rm = TRUE) # Find the maximum value between x and y for each row, ignoring NA
  )
# This example demonstrates pmin() and pmax(), which operate row by row across multiple input vectors to determine the minimum and maximum values for each corresponding set of elements.

# Example of incorrect use of min() and max() within mutate()
df |>
  mutate(
    min = min(x, y, na.rm = TRUE), # Find the overall minimum value in x and y
    max = max(x, y, na.rm = TRUE) # Find the overall maximum value in x and y
  )
# This example illustrates the difference between pmin()/pmax() and min()/max(). When min() and max() are used within mutate(), they return a single summary value (the overall minimum and maximum) which is then recycled for every row, which is usually not the desired outcome when comparing values across rows.

# 13.4.3 Modular arithmetic

# Example of integer division using %/%
1:10 %/% 3 # Perform integer division of the sequence 1 to 10 by 3
# This example shows the %/% operator, which performs division and then truncates the result to the nearest whole number (integer division).

# Example of the modulo operator using %%
1:10 %% 3 # Compute the remainder when each number in the sequence 1 to 10 is divided by 3
# This example demonstrates the %% operator, which calculates the remainder of a division.

# Example of extracting hour and minute from sched_dep_time using modular arithmetic
flights |>
  mutate(
    hour = sched_dep_time %/% 100, # Integer divide sched_dep_time by 100 to get the hour
    minute = sched_dep_time %% 100, # Get the remainder when sched_dep_time is divided by 100 to get the minute
    .keep = "used" # Keep only the original sched_dep_time and the newly created hour and minute columns
  )
# This example shows a practical application of modular arithmetic to separate the 'sched_dep_time' (which is in HHMM format) into two distinct 'hour' and 'minute' columns.

# Example of analyzing proportion of cancelled flights by hour
flights |>
  group_by(hour = sched_dep_time %/% 100) |> # Group flights by the scheduled departure hour
  summarize(prop_cancelled = mean(is.na(dep_time)), # Calculate the proportion of cancelled flights (missing dep_time) for each hour
            n = n()) |> # Count the number of flights in each hour
  filter(hour > 1) |> # Filter out the first hour for better visualization
  ggplot(aes(x = hour, y = prop_cancelled)) + # Create a ggplot with hour on the x-axis and proportion cancelled on the y-axis
  geom_line(color = "grey50") + # Add a line connecting the points
  geom_point(aes(size = n)) # Add points sized by the number of flights in each hour
# This example combines grouping, modular arithmetic, and summary functions to analyze how the proportion of cancelled flights varies across different scheduled departure hours of the day, and then visualizes this relationship.

# 13.4.4 Logarithms

# No direct code examples provided in this subsection, but it discusses the log(), log2(), and log10() functions and their inverses exp(), 2^, and 10^.
# These functions are used for transforming data that spans several orders of magnitude or for converting exponential relationships into linear ones.

# 13.4.5 Rounding

# Example of rounding to the nearest integer
round(123.456) # Round the number 123.456 to the nearest whole number
# This example shows the basic usage of the round() function, which rounds a number to the closest integer using "round half to even" (Banker's rounding).

# Example of rounding to a specified number of digits
round(123.456, 2) # Round to two decimal places
round(123.456, 1) # Round to one decimal place
round(123.456, -1) # Round to the nearest ten
round(123.456, -2) # Round to the nearest hundred
# These examples demonstrate how the digits argument in round() controls the precision of the rounding, with positive values for decimal places and negative values for rounding to powers of ten.

# Example of Banker's rounding
round(c(1.5, 2.5)) # Round 1.5 and 2.5 to the nearest even integer
# This example illustrates Banker's rounding, where numbers exactly halfway between two integers are rounded to the nearest even integer. Both 1.5 and 2.5 are rounded to 2.

# Example using floor() to round down
x <- 123.456 # Assign a value to x
floor(x) # Round x down to the nearest integer
# This example shows the floor() function, which always rounds a number down to the nearest integer.

# Example using ceiling() to round up
ceiling(x) # Round x up to the nearest integer
# This example shows the ceiling() function, which always rounds a number up to the nearest integer.

# Example of rounding down to the nearest two decimal places
floor(x / 0.01) * 0.01 # Scale down, round down, and scale back up to round down to two decimal places
# This example demonstrates a technique to round to a specific decimal place (here, two) using floor() by scaling the number, applying floor(), and then scaling back.

# Example of rounding up to the nearest two decimal places
ceiling(x / 0.01) * 0.01 # Scale down, round up, and scale back up to round up to two decimal places
# This example shows a similar technique using ceiling() to round up to a specific decimal place (here, two).

# Example of rounding to the nearest multiple of 4
round(x / 4) * 4 # Scale down by 4, round to the nearest integer, and scale back up by 4
# This example illustrates how to round to the nearest multiple of a number (here, 4) by dividing, rounding, and then multiplying.

# Example of rounding to the nearest 0.25
round(x / 0.25) * 0.25 # Scale down by 0.25, round to the nearest integer, and scale back up by 0.25
# This example shows how to round to the nearest multiple of a decimal number (here, 0.25) using the same principle of scaling, rounding, and scaling back.

# 13.4.6 Cutting numbers into ranges

# Example of using cut() to break a numeric vector into discrete buckets
x <- c(1, 2, 5, 10, 15, 20) # Create a numeric vector
cut(x, breaks = c(0, 5, 10, 15, 20)) # Cut the vector into intervals defined by the breaks
# This example uses the cut() function to categorize the values in the numeric vector 'x' into discrete intervals based on the specified 'breaks'.

# Example of using cut() with unevenly spaced breaks
cut(x, breaks = c(0, 5, 10, 100)) # Cut the vector into intervals with different widths
# This example demonstrates that the 'breaks' argument in cut() does not require evenly spaced intervals.

# Example of using cut() with labels
cut(x,
    breaks = c(0, 5, 10, 15, 20),
    labels = c("sm", "md", "lg", "xl")) # Cut the vector and assign custom labels to each interval
# This example shows how to use the 'labels' argument in cut() to provide meaningful names for each of the generated intervals.

# Example of using cut() with values outside the range of breaks
y <- c(NA, -10, 5, 10, 30) # Create a numeric vector with values outside the breaks
cut(y, breaks = c(0, 5, 10, 15, 20)) # Cut the vector using predefined breaks
# This example demonstrates that values in the input vector that fall outside the range defined by the 'breaks' argument in cut() will be assigned an NA value.

# 13.4.7 Cumulative and rolling aggregates

# Example of cumulative sum using cumsum()
x <- 1:10 # Create a sequence of numbers from 1 to 10
cumsum(x) # Calculate the cumulative sum of the elements in x
# This example uses the cumsum() function to compute a vector where each element is the sum of all preceding elements in the original vector, up to that point.

# 13.5 General transformations

# 13.5.1 Ranks

# Example of minimum rank using min_rank()
x <- c(1, 2, 2, 3, 4, NA) # Create a numeric vector with ties and NA
min_rank(x) # Calculate the minimum rank of each element
# This example shows how min_rank() assigns ranks to elements, with ties receiving the same (lower) rank, and NA values resulting in NA ranks.

# Example of minimum rank with descending order
min_rank(desc(x)) # Calculate the minimum rank in descending order
# This example uses desc() within min_rank() to rank the elements in descending order, so the largest value gets the lowest rank.

# Example comparing different ranking functions
df <- tibble(x = x) # Create a tibble from the numeric vector
df |>
  mutate(
    row_number = row_number(x), # Assign row numbers based on the order of x
    dense_rank = dense_rank(x), # Assign dense ranks, with ties receiving the same rank and no gaps in the ranking
    percent_rank = percent_rank(x), # Calculate the percentage rank of each element
    cume_dist = cume_dist(x) # Calculate the cumulative distribution of each element
  )
# This example demonstrates several different ranking functions provided by dplyr. row_number() assigns unique ranks based on the order, dense_rank() handles ties similarly to min_rank() but without gaps, percent_rank() shows the percentage of values below the current value, and cume_dist() gives the cumulative proportion of values less than or equal to the current value.

# Example of using row_number() without arguments inside mutate()
df <- tibble(id = 1:10) # Create a tibble with an ID column
df |>
  mutate(
    row0 = row_number() - 1, # Calculate the row number starting from 0
    three_groups = row0 %% 3, # Divide rows into three groups using the modulo operator
    three_in_each_group = row0 %/% 3 # Assign an identifier for every three rows using integer division
  )
# This example shows how row_number() can be used without an argument inside mutate() to get the current row number. It then demonstrates how to use this with modular arithmetic to create grouping variables.

# 13.5.2 Offsets

# Example of using lag() to get the previous value
x <- c(2, 5, 11, 11, 19, 35) # Create a numeric vector
lag(x) # Get the vector with elements shifted down by one position, with NA at the start
# This example uses lag() to create a new vector where each element is the element preceding it in the original vector. The first element is replaced by NA.

# Example of using lead() to get the next value
lead(x) # Get the vector with elements shifted up by one position, with NA at the end
# This example uses lead() to create a new vector where each element is the element following it in the original vector. The last element is replaced by NA.

# Example of finding the difference between consecutive values using lag()
x - lag(x) # Subtract the lagged vector from the original to find the difference
# This example demonstrates a common use case of lag(), which is to calculate the difference between each value and the value that came before it in the sequence.

# Example of identifying when consecutive values are the same using lag()
x == lag(x) # Compare the vector with its lagged version to find where values are equal
# This example shows how lag() can be used for comparisons across consecutive rows, in this case, to identify instances where a value is the same as the preceding value.

# Example of leading by more than one position
lead(x, n = 2) # Get the vector with elements shifted up by two positions
# This example demonstrates the 'n' argument in lead(), which allows you to specify the number of positions to offset.

# 13.5.3 Consecutive identifiers

# Example of identifying gaps using lag() and logical comparison
events <- tibble(
  time = c(0, 1, 2, 3, 5, 10, 12, 15, 17, 19, 20, 27, 28, 30)
) # Create a tibble of event times
events <- events |>
  mutate(
    diff = time - lag(time, default = first(time)), # Calculate the time difference between consecutive events
    has_gap = diff >= 5 # Identify if the time difference is greater than or equal to 5
  )
events
# This example calculates the time difference between consecutive events and identifies whether a gap of 5 or more time units has occurred. The 'default' argument in lag() provides a starting value for the first difference.

# Example of creating a grouping variable based on gaps using cumsum()
events |>
  mutate(
    group = cumsum(has_gap) # Create a group identifier that increments whenever there is a gap
  )
# This example uses cumsum() on the logical 'has_gap' column. Each time 'has_gap' is TRUE, the cumulative sum increases by 1, effectively creating a new group identifier for consecutive events separated by a gap.

# Example of using consecutive_id() to identify consecutive identical values
df <- tibble(
  x = c("a", "a", "a", "b", "c", "c", "d", "e", "a", "a", "b", "b"),
  y = c(1, 2, 3, 2, 4, 1, 3, 9, 4, 8, 10, 199)
) # Create a tibble with repeated values in column x
df |>
  group_by(id = consecutive_id(x)) |> # Create a group identifier that changes when x changes
  slice_head(n = 1) # Keep only the first row within each group
# This example uses consecutive_id(x) to create a new 'id' column. The 'id' increments only when the value in the 'x' column changes. Then, slice_head(n = 1) is used within each of these consecutive groups to keep only the first occurrence of each repeated 'x' value.

# 13.6 Numeric summaries

# 13.6.1 Center

# Example comparing mean and median daily departure delay
flights |>
  group_by(year, month, day) |>
  summarize(
    mean = mean(dep_delay, na.rm = TRUE), # Calculate the mean departure delay for each day
    median = median(dep_delay, na.rm = TRUE), # Calculate the median departure delay for each day
    n = n(), # Count the number of flights for each day
    .groups = "drop"
  ) |>
  ggplot(aes(x = mean, y = median)) + # Create a scatterplot of mean vs. median delay
  geom_abline(slope = 1, intercept = 0, color = "white", linewidth = 2) + # Add a diagonal line for reference
  geom_point() # Add points for each day
# This example calculates and then visualizes the daily mean and median departure delays, allowing for a comparison of these two measures of central tendency. The difference between the mean and median can indicate the skewness of the delay distribution.

# 13.6.2 Minimum, maximum, and quantiles

# Example comparing maximum and 95th percentile departure delay
flights |>
  group_by(year, month, day) |>
  summarize(
    max = max(dep_delay, na.rm = TRUE), # Calculate the maximum departure delay for each day
    q95 = quantile(dep_delay, 0.95, na.rm = TRUE), # Calculate the 95th percentile of departure delay for each day
    .groups = "drop"
  )
# This example calculates both the maximum departure delay and the 95th percentile for each day. Comparing these values can help identify the impact of extreme outliers on the maximum delay.

# 13.6.3 Spread

# Example analyzing the inter-quartile range of distance by origin and destination
flights |>
  group_by(origin, dest) |>
  summarize(
    distance_iqr = IQR(distance), # Calculate the inter-quartile range of the distance for each origin-destination pair
    n = n(), # Count the number of flights for each origin-destination pair
    .groups = "drop"
  ) |>
  filter(distance_iqr > 0) # Filter for cases where the IQR is greater than 0
# This example calculates the inter-quartile range (IQR) of the 'distance' for each unique combination of 'origin' and 'dest'. A non-zero IQR suggests variability in the recorded distances for the same route, potentially indicating data issues.

# 13.6.5 Positions

# Example extracting the first, fifth, and last departure for each day
flights |>
  group_by(year, month, day) |>
  summarize(
    first_dep = first(dep_time, na_rm = TRUE), # Get the first departure time of the day
    fifth_dep = nth(dep_time, 5, na_rm = TRUE), # Get the fifth departure time of the day
    last_dep = last(dep_time, na_rm = TRUE) # Get the last departure time of the day
  )
# This example demonstrates the use of first(), nth(), and last() to extract values at specific positions within each group (in this case, the first, fifth, and last departure times for each day). The na_rm = TRUE argument ensures that missing values are ignored when determining the position.

# Example filtering based on the rank of scheduled departure time
flights |>
  group_by(year, month, day) |>
  mutate(r = min_rank(sched_dep_time)) |> # Calculate the rank of scheduled departure time within each day
  filter(r %in% c(1, max(r))) # Filter for flights with the earliest (rank 1) or latest (maximum rank) scheduled departure time each day
# This example combines ranking (min_rank()) and filtering to select the flights with the earliest and latest scheduled departure times for each day. This shows an alternative to using first() and last() when you need to keep all the information about those flights.

# 13.6.6 With mutate()

# Example calculating the proportion of a total within groups
# Assuming you have a grouped data frame 'df' with a numeric column 'x'
# df |> mutate(proportion = x / sum(x))
# This example (conceptual, as no specific data frame is given in this subsection's explanation) shows how to use mutate() along with a summary function (sum()) to calculate the proportion of each value within its group to the total of that group.

# Example computing a Z-score (standardized value) within groups
# Assuming you have a grouped data frame 'df' with a numeric column 'x'
# df |> mutate(z_score = (x - mean(x)) / sd(x))
# This example (conceptual) illustrates how to calculate the Z-score for each value within its group by subtracting the group mean and dividing by the group standard deviation, using mutate() and the summary functions mean() and sd().

# Example standardizing to a range of [1] within groups
# Assuming you have a grouped data frame 'df' with a numeric column 'x'
# df |> mutate(scaled = (x - min(x)) / (max(x) - min(x)))
# This example (conceptual) shows how to standardize values within each group to a range between 0 and 1 by subtracting the group minimum and dividing by the group range (maximum - minimum), using mutate() and the summary functions min() and max().

# Example computing an index based on the first observation within groups
# Assuming you have a grouped data frame 'df' with a numeric column 'x'
# df |> mutate(index = x / first(x))
# This example (conceptual) demonstrates how to create an index by dividing each value within a group by the first value of that group, using mutate() and the position summary function first().


