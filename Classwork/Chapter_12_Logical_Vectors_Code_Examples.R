# Chapter 12. Logical vectors
# R Code Examples

#   Hadley Wickham, Mine Çetinkaya-Rundel, Garrett Grolemund (2023).
#   R for Data Science: Import, Tidy, Transform, Visualize, and Model Data, 2nd Edition.
#   O'Reilly Media, Inc.

# Prerequisites
library(tidyverse)
library(nycflights13)

# Example 1: Creating dummy data [1]
x <- c(1, 2, 3, 5, 7, 11, 13)
x * 2
# **This creates a numeric vector `x` and then multiplies each element by 2, demonstrating a simple manipulation of a numeric vector** [1].

# Example 2: Creating a data frame [2]
df <- tibble(x)
df |>
  mutate(y = x * 2)
# **This creates a tibble (data frame) from the vector `x` and adds a new column `y` which is twice the value of `x`, illustrating how to create and modify data frames** [2].

# 12.2 Comparisons

# Example 3: Filtering flights based on time and delay [3]
flights |>
  filter(dep_time > 600 & dep_time < 2000 & abs(arr_delay) < 20)
# **This filters the `flights` dataset to find flights that departed between 6:00 AM and 8:00 PM and arrived roughly on time (within 20 minutes)** [3].

# Example 4: Creating logical variables with mutate [4]
flights |>
  mutate(
    daytime = dep_time > 600 & dep_time < 2000,
    approx_ontime = abs(arr_delay) < 20,
    .keep = "used"
  )
# **This uses `mutate` to create new logical variables `daytime` and `approx_ontime` based on conditions applied to `dep_time` and `arr_delay`, enhancing data context** [4].

# Example 5: Equivalent filtering using logical variables [5]
flights |>
  mutate(
    daytime = dep_time > 600 & dep_time < 2000,
    approx_ontime = abs(arr_delay) < 20,
  ) |>
  filter(daytime & approx_ontime)
# **This shows that filtering can be done either directly or by first creating logical variables and then filtering based on those variables** [5].

# 12.2.1 Floating point comparison

# Example 6: Floating-point comparison issue [5]
x <- c(1 / 49 * 49, sqrt(2)^2)
x
x == c(1, 2)
# **This demonstrates the potential issue of comparing floating-point numbers directly due to how computers store numbers, which can lead to unexpected `FALSE` results** [5].

# Example 7: Using near() for floating-point comparison [6]
dplyr::near(x, c(1, 2))
# **This uses `near()` from dplyr to compare floating-point numbers, which accounts for small differences and returns `TRUE`** [6].

# 12.2.2 Missing values

# Example 8: NA comparison [7]
NA > 5
10 == NA
NA == NA
# **This illustrates that any comparison involving `NA` (missing value) will return `NA`, emphasizing that missing values represent unknown quantities** [7].

# Example 9: Incorrect filtering of missing values [8]
flights |>
  filter(dep_time == NA)
# **This demonstrates an incorrect attempt to filter rows where `dep_time` is `NA`; it doesn't work because `dep_time == NA` always results in `NA` and `filter()` drops missing values** [8].

# 12.2.3 is.na()

# Example 10: Using is.na() to detect missing values [8]
is.na(c(TRUE, NA, FALSE))
is.na(c(1, NA, 3))
is.na(c("a", NA, "b"))
# **This uses `is.na()` to identify missing values in different types of vectors (logical, numeric, character), returning `TRUE` for `NA` and `FALSE` otherwise** [8].

# Example 11: Filtering missing dep_time values [9]
flights |>
  filter(is.na(dep_time))
# **This correctly filters the `flights` dataset to show only the rows where `dep_time` is missing, using `is.na()` within `filter()`** [9].

# Example 12: Arranging with missing values [10]
flights |>
  filter(month == 1, day == 1) |>
  arrange(dep_time)

flights |>
  filter(month == 1, day == 1) |>
  arrange(desc(is.na(dep_time)), dep_time)
# **This demonstrates how to use `arrange()` to sort data with missing values, and how to ensure that missing values are either at the beginning or end of the sorted data** [10].

# 12.3 Boolean algebra

# Example 13: Creating a tibble with logical values [11]
df <- tibble(x = c(TRUE, FALSE, NA))
df |>
  mutate(
    and = x & NA,
    or = x | NA
  )
# **This shows how logical operations (`&` and `|`) behave with missing values (`NA`), resulting in `NA` under certain conditions** [11].

# Example 14: Incorrect order of operations [12]
flights |>
  filter(month == 11 | 12)
# **This illustrates a common mistake in R where the `|` (or) operator is used incorrectly, leading to unintended results because R converts non-zero numbers to `TRUE`** [12].

# 12.3.3 %in%

# Example 15: Using %in% to check for multiple values [13]
1:12 %in% c(1, 5, 11)
letters[1:10] %in% c("a", "e", "i", "o", "u")
# **This uses `%in%` to check if elements of one vector are present in another vector, returning a logical vector indicating matches** [13].

# Example 16: Filtering with %in% [13]
flights |>
  filter(month %in% c(11, 12))
# **This filters the `flights` dataset to include only flights that occurred in November (11) or December (12), using the `%in%` operator** [13].

# Example 17: Using %in% with NA [13]
c(1, 2, NA) == NA
c(1, 2, NA) %in% NA
# **This contrasts the behavior of `==` and `%in%` with `NA`. `==` always returns NA when comparing with NA, while `%in%` returns TRUE if NA is present in the vector being checked** [13].

# Example 18: Filtering dep_time with NA and a specific time [14]
flights |>
  filter(dep_time %in% c(NA, 0800))
# **This filters the `flights` dataset to include rows where `dep_time` is either NA or 0800, combining missing values and specific values in a single filter** [14].

# 12.4 Summaries

# 12.4.1 Logical summaries

# Example 19: Summarizing with all() and any() [15]
flights |>
  group_by(year, month, day) |>
  summarize(
    all_delayed = all(dep_delay <= 60, na.rm = TRUE),
    any_long_delay = any(arr_delay >= 300, na.rm = TRUE),
    .groups = "drop"
  )
# **This uses `all()` and `any()` to summarize whether all flights were delayed by less than an hour or if any flight had a long delay (5 hours or more) on each day** [15].

# 12.4.2 Numeric summaries of logical vectors

# Example 20: Calculating proportion and count of delayed flights [16]
flights |>
  group_by(year, month, day) |>
  summarize(
    proportion_delayed = mean(dep_delay <= 60, na.rm = TRUE),
    count_long_delay = sum(arr_delay >= 300, na.rm = TRUE),
    .groups = "drop"
  )
# **This calculates the proportion of flights delayed by less than an hour and the count of flights delayed by 5 hours or more for each day** [16].

# 12.4.3 Logical subsetting

# Example 21: Filtering and summarizing delayed flights [17]
flights |>
  filter(arr_delay > 0) |>
  group_by(year, month, day) |>
  summarize(
    behind = mean(arr_delay),
    n = n(),
    .groups = "drop"
  )
# **This filters for delayed flights and then calculates the average delay, showing how to summarize a subset of the data** [17].

# Example 22: Inline filtering with logical subsetting [18]
flights |>
  group_by(year, month, day) |>
  summarize(
    behind = mean(arr_delay[arr_delay > 0], na.rm = TRUE),
    ahead = mean(arr_delay[arr_delay < 0], na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
# **This calculates the average arrival delay for flights arriving behind and ahead of schedule using inline filtering within `summarize()`** [18].

# 12.5 Conditional transformations

# 12.5.1 if_else()

# Example 23: Labeling numeric vector as positive or negative [19]
x <- c(-3:3, NA)
if_else(x > 0, "+ve", "-ve")
# **This labels a numeric vector as "+ve" or "-ve" based on whether the values are positive, using `if_else()`** [19].

# Example 24: Handling missing values in if_else() [20]
if_else(x > 0, "+ve", "-ve", "???")
# **This extends the previous example by handling `NA` values, labeling them as "???"** [20].

# Example 25: Implementing abs() with if_else() [20]
if_else(x < 0, -x, x)
# **This implements a basic absolute value function using `if_else()`** [20].

# Example 26: Implementing coalesce() with if_else() [20]
x1 <- c(NA, 1, 2, NA)
y1 <- c(3, NA, 4, 6)
if_else(is.na(x1), y1, x1)
# **This implements a coalesce function, replacing `NA` values in `x1` with corresponding values from `y1`** [20].

# Example 27: Nested if_else() to handle zero values [21]
if_else(x == 0, "0", if_else(x < 0, "-ve", "+ve"), "???")
# **This uses nested `if_else()` statements to label values as "+ve", "-ve", or "0", also handling `NA` values** [21].

# 12.5.2 case_when()

# Example 28: Using case_when() for multiple conditions [22]
x <- c(-3:3, NA)
case_when(
  x == 0 ~ "0",
  x < 0 ~ "-ve",
  x > 0 ~ "+ve",
  is.na(x) ~ "???"
)
# **This uses `case_when()` to label a numeric vector based on multiple conditions, including handling `NA` values** [22].

# Example 29: Using .default in case_when() [23]
case_when(
  x < 0 ~ "-ve",
  x > 0 ~ "+ve",
  .default = "???"
)
# **This uses the `.default` argument in `case_when()` to provide a default value when none of the conditions are met** [23].

# Example 30: Handling overlapping conditions in case_when() [23]
case_when(
  x > 0 ~ "+ve",
  x > 2 ~ "big"
)
# **This demonstrates that `case_when()` only uses the first matching condition, which is important to consider when conditions overlap** [23].

# Example 31: Labelling arrival delay with case_when() [24]
flights |>
  mutate(
    status = case_when(
      is.na(arr_delay) ~ "cancelled",
      arr_delay < -30 ~ "very early",
      arr_delay < -15 ~ "early",
      abs(arr_delay) <= 15 ~ "on time",
      arr_delay < 60 ~ "late",
      arr_delay < Inf ~ "very late",
    ),
    .keep = "used"
  )
# **This uses `case_when()` to create a new `status` variable based on different ranges of arrival delays, providing a comprehensive example of conditional labeling** [24].

