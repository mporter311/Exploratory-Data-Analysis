# Set and check the working directory
setwd("C:/Users/mlporter/OneDrive - Coast Guard Academy/3c Year/Spring Semester/Expl Data Analysis/Projects")
getwd()

# Load necessary library
library(dplyr)

# Read the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Check the structure of the data
glimpse(vc_data)

# View the first few rows
head(vc_data)

# Rename columns (remove spaces)
colnames(vc_data) <- trimws(colnames(vc_data))  # Trim extra spaces
vc_data <- vc_data %>%
  rename(funding_total_usd = `funding_total_usd`, market = `market`)

# Check dimensions
cat("Rows, Columns:", dim(vc_data), "\n")

# Identify categorical columns
CATEGORICAL <- names(vc_data)[sapply(vc_data, is.character)]

# Function to show statistics of categorical columns
show_stats <- function(columns, df) {
  stat <- data.frame(
    Column = columns,
    Unique_Values = sapply(df[columns], function(col) length(unique(col))),
    Missing_Percentage = sapply(df[columns], function(col) mean(is.na(col)) * 100),
    Data_Type = sapply(df[columns], class)
  )
  return(stat)
}

print(show_stats(CATEGORICAL, vc_data))

# Drop unnecessary columns
vc_data <- vc_data %>%
  select(-c(state_code, permalink, homepage_url, category_list))

# Convert 'funding_total_usd' to integer
str_to_int <- function(s) {
  s <- gsub(",", "", s)  # Remove commas
  if (grepl("-", s)) {
    return(0)  # Convert dashes to zero
  }
  return(suppressWarnings(as.numeric(s)))  # Convert to numeric with warning suppression
}

vc_data$funding_total_usd <- sapply(vc_data$funding_total_usd, str_to_int)

# Remove rows where funding is zero
vc_data <- vc_data %>% filter(funding_total_usd != 0)

# Show stats for numeric columns
NUMERIC_COLUMNS <- names(vc_data)[sapply(vc_data, is.numeric)]
print(show_stats(NUMERIC_COLUMNS, vc_data))

# Drop missing values and duplicates
vc_data <- vc_data %>%
  na.omit() %>%
  distinct()

# Final dataset overview
cat("Length after cleanup:", nrow(vc_data), "\n")
print(names(vc_data))
summary(vc_data)


# Graph 1 Numerical Summary

# Variable 1: Category List
# Type: Categorical Variable

# Checks count of missing Categories
sum(is.na(category_list_funding))

# Summary statistics for 'total_funding'
summary(top_50_category_list_funding$total_funding)

# Count the number of distinct categories
num_distinct_categories <- n_distinct(top_50_category_list_funding$category_list)

# Print the count of distinct categories
cat("Number of distinct categories:", num_distinct_categories, "\n")


# Variable 2: Total Funding 
# Type: Numerical 

sum(is.na(total_funding))

# Summary statistics for 'total_funding'
summary(top_50_category_list_funding$total_funding)

# Count the number of distinct funding values
num_distinct_funding <- n_distinct(top_50_category_list_funding$total_funding)

# Print the count of distinct funding values
cat("Number of distinct total funding values:", num_distinct_funding, "\n")

sum(vc_data$funding_total_usd)
sum(!is.na(vc_data$funding_total_usd))
