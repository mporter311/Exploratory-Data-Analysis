getwd()

setwd("C:/Users/mlporter/OneDrive - Coast Guard Academy/3c Year/Spring Semester/Expl Data Analysis/Projects")

getwd()

# Read the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Code for Graph #1
# Load required libraries
library(cluster)
library(tidyr)
library(dplyr)
library(ggplot2)
library(scales)  # For formatting axis labels

# Ensure 'funding_total_usd' is properly converted to numeric
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))

# Ensure there are no NA values after conversion
vc_data <- vc_data %>%
  filter(!is.na(funding_total_usd), !is.na(category_list))  # Ensure category_list is not NA
# Separate categories into multiple rows
vc_data_category_list <- vc_data %>%
  separate_rows(category_list, sep = "\\|") %>%
  filter(category_list != "")

# Aggregate number of startups per category
category_list_stats <- vc_data_category_list %>%
  group_by(category_list) %>%
  summarize(
    num_startups = n(),  # Count startups in each category
    total_funding = sum(funding_total_usd, na.rm = TRUE)  # Total funding per category
  ) %>%
  arrange(desc(num_startups))  # Sort by number of startups

# Select the top 50 categories by number of startups
top_50_category_list <- category_list_stats %>%
  slice_max(order_by = num_startups, n = 50)

# Print the top 50 categories
print(top_50_category_list)

# Graph #1 Expository: Top 50 Categories by Number of Startups vs. Total Funding

ggplot(top_50_category_list, aes(x = reorder(category_list, num_startups), y = total_funding)) +
  geom_col(fill = "steelblue") +
  scale_y_continuous(labels = comma) +  # Format y-axis labels
  coord_flip() +  # Flip for better readability
  labs(title = "Top 50 Startup Categories by Number of Startups vs. Total FUnding Per Category",
       x = "Category",
       y = "Total Funding (USD)") +
  theme_minimal()
#-----------------------------------------------------------------------------
# Numerical Summary for Data in Graph

# Summary for Categorical Variable (category_list)
cat_summary <- top_50_category_list %>%
  summarize(
    n_total = n(),  # Total values
    n_distinct = n_distinct(category_list),  # Unique categories
    n_missing = sum(is.na(category_list)),  # Missing values
    n_levels = n_distinct(category_list)  # Number of levels (should be 50)
  )

print(cat_summary)

# Summary for Numerical Variable (total_funding)

# Ensure numbers are not displayed in scientific notation
options(scipen = 999)

# Summary for Numerical Variable (Total Funding per Category in Top 50)
num_summary <- top_50_category_list %>%
  summarize(
    n_total = n(),  
    n_distinct = n_distinct(total_funding),  
    n_missing = sum(is.na(total_funding)),  
    min = min(total_funding, na.rm = TRUE),
    Q1 = quantile(total_funding, 0.25, na.rm = TRUE),
    median = median(total_funding, na.rm = TRUE),
    Q3 = quantile(total_funding, 0.75, na.rm = TRUE),
    max = max(total_funding, na.rm = TRUE),
    mean = mean(total_funding, na.rm = TRUE),
    std_dev = sd(total_funding, na.rm = TRUE)
  )

# Force standard numeric formatting
print(num_summary)


# Summary for Raw Total Funding Across All Startups
raw_funding_summary <- vc_data %>%
  summarize(
    n_total = n(),
    n_distinct = n_distinct(funding_total_usd),
    n_missing = sum(is.na(funding_total_usd)),
    min = min(funding_total_usd, na.rm = TRUE),
    Q1 = quantile(funding_total_usd, 0.25, na.rm = TRUE),
    median = median(funding_total_usd, na.rm = TRUE),
    Q3 = quantile(funding_total_usd, 0.75, na.rm = TRUE),
    max = max(funding_total_usd, na.rm = TRUE),
    mean = mean(funding_total_usd, na.rm = TRUE),
    std_dev = sd(funding_total_usd, na.rm = TRUE)
  )

# Force standard numeric formatting for raw total funding summary
print(format(raw_funding_summary, big.mark = ",", scientific = FALSE))

#----------------------------------------------------------------------------
# Graph #2 Code - Total Funding vs. Top 20 Countries

# Graph 2 Expository Data - Total Funding vs. Top 20 Countries 

# Create the refined expository line graph without bold for specific countries
ggplot(top_20_countries_funding, aes(x = reorder(country_code, -total_funding), y = total_funding, group = 1)) +
  geom_line(color = "steelblue", size = 1.2) +  # Refined line with better visibility
  geom_point(color = "red", size = 3) +  # Highlight key points
  geom_text(data = top_20_countries_funding %>%
              slice_max(order_by = total_funding, n = 3) %>%
              filter(!country_code %in% c("USA", "CHN", "GBR")), 
            aes(label = country_code), vjust = -0.5, hjust = 0.5, size = 5) +  # Exclude bold for USA, China, GBR
  scale_y_continuous(labels = comma) +  # Format y-axis labels for readability
  labs(title = "Top 20 Countries by Total Startup Funding",
       subtitle = "Funding amounts vary significantly, with some countries far ahead",
       x = "Top 20 Countries",
       y = "Total Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1, vjust = 1, size = 10))  # Adjusted for readability


# Numerical Summary of Data

# Load necessary library
library(dplyr)

# Summary for categorical variable 'country_code'
country_summary <- top_20_countries_funding %>%
  summarise(
    n_total = n(),
    n_distinct = n_distinct(country_code),
    n_missing = sum(is.na(country_code)),
    n_levels = n_distinct(country_code)  # Should be 20 for top 20 countries
  )

funding_summary1 <- top_20_countries_funding %>%
  summarise(
    n_total = n(),  # Total number of rows
    n_distinct = n_distinct(total_funding, na.rm = TRUE),  # Unique funding values
    n_missing = sum(is.na(total_funding))  # Count missing values
  )

# Summary for numerical variable 'total_funding'
funding_summary <- top_20_countries_funding %>%
  summarise(
    min = min(total_funding, na.rm = TRUE),
    Q1 = quantile(total_funding, 0.25, na.rm = TRUE),
    median = median(total_funding, na.rm = TRUE),
    Q3 = quantile(total_funding, 0.75, na.rm = TRUE),
    max = max(total_funding, na.rm = TRUE),
    mean = mean(total_funding, na.rm = TRUE),
    std_dev = sd(total_funding, na.rm = TRUE)
  )

# Display the results
print("Categorical Variable: country_code Summary")
print(country_summary)


print("Numerical Variable: total_funding Summary")
print(funding_summary1)
print(funding_summary)


# Load the dataset
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Filter out rows where country_code is blank AND region and state_code are also blank
filtered_data <- vc_data[!(vc_data$country_code == "" & vc_data$region == "" & vc_data$state_code == ""), ]

# Aggregate funding_total_usd by country_code and find the top 20 countries
library(dplyr)

top_countries <- filtered_data %>%
  group_by(country_code) %>%
  summarise(total_funding = sum(as.numeric(funding_total_usd), na.rm = TRUE)) %>%
  arrange(desc(total_funding)) %>%
  slice_head(n = 20)

# Display the top 20 countries
print(top_countries)




# Load necessary library
library(dplyr)

# Numerical summary for country_code
summary_country_code <- vc_data %>%
  summarise(
    total_distinct_country_codes = n_distinct(country_code), # Count distinct values
    blank_country_codes = sum(country_code == "", na.rm = TRUE), # Count blanks
    total_rows = n() # Total rows in the dataset
  )

# Print the results
print(summary_country_code)


# Load necessary library
library(dplyr)

# Replace "-" with NA in funding_total_usd and convert to numeric
vc_data <- vc_data %>%
  mutate(funding_total_usd = ifelse(funding_total_usd == "-", NA, funding_total_usd),
         funding_total_usd = as.numeric(funding_total_usd))

# Group by country_code and calculate the total funding for each country
funding_by_country <- vc_data %>%
  group_by(country_code) %>%
  summarise(total_funding = sum(funding_total_usd, na.rm = TRUE)) %>%
  filter(!is.na(country_code) & country_code != "") # Remove rows with blank or NA country_code

# Generate numerical summary for the total funding sums
funding_summary <- funding_by_country %>%
  summarise(
    n_distinct_countries = n(), # Number of distinct countries
    missing_funding_values = sum(is.na(total_funding)), # Number of missing values (should be zero after grouping)
    min_funding = min(total_funding, na.rm = TRUE), # Minimum funding
    Q1_funding = quantile(total_funding, 0.25, na.rm = TRUE), # First quartile
    median_funding = median(total_funding, na.rm = TRUE), # Median funding
    mean_funding = mean(total_funding, na.rm = TRUE), # Mean funding
    Q3_funding = quantile(total_funding, 0.75, na.rm = TRUE), # Third quartile
    max_funding = max(total_funding, na.rm = TRUE), # Maximum funding
    std_dev_funding = sd(total_funding, na.rm = TRUE) # Standard deviation
  )

# Print the numerical summary
print(funding_summary)







# Convert blank strings to NA in the 'funding_total_usd' column
vc_data$funding_total_usd[vc_data$funding_total_usd == ""] <- NA

# Convert 'funding_total_usd' to numeric if it was in a character format
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))

# Summary for 'funding_total_usd'
funding_summary <- vc_data %>%
  summarise(
    n_total = n(),  # Total number of entries
    n_distinct = n_distinct(funding_total_usd),  # Number of distinct values
    n_missing = sum(is.na(funding_total_usd))  # Number of missing values (NA)
  )

# Display the results
print(funding_summary)


# Convert blank strings to NA in the 'funding_total_usd' column
vc_data$funding_total_usd[vc_data$funding_total_usd == ""] <- NA

# Convert 'funding_total_usd' to numeric if it was in a character format
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))

# Numerical summary for 'funding_total_usd'
funding_summary <- vc_data %>%
  summarise(
    min = min(funding_total_usd, na.rm = TRUE),
    Q1 = quantile(funding_total_usd, 0.25, na.rm = TRUE),
    median = median(funding_total_usd, na.rm = TRUE),
    Q3 = quantile(funding_total_usd, 0.75, na.rm = TRUE),
    max = max(funding_total_usd, na.rm = TRUE),
    mean = mean(funding_total_usd, na.rm = TRUE),
    std_dev = sd(funding_total_usd, na.rm = TRUE)
  )

# Display the numerical summary
print(funding_summary)





11# Load necessary libraries
library(dplyr)
library(ggplot2)
library(scales)

# Read the dataset (Modify path if needed)
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Ensure 'funding_total_usd' is converted to numeric
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))

# Remove NA values after conversion
vc_data <- vc_data %>%
  filter(!is.na(funding_total_usd), !is.na(country_code))  # Ensure country_code is not NA

# Aggregate total funding by country
country_funding <- vc_data %>%
  group_by(country_code) %>%
  summarize(total_funding = sum(funding_total_usd, na.rm = TRUE)) %>%
  arrange(desc(total_funding))  # Sort by total funding

# Select the top 20 countries by total funding
top_20_countries_funding <- country_funding %>%
  slice_max(order_by = total_funding, n = 20)

# Print the dataset for verification
print(top_20_countries_funding)

# --------------------- NUMERICAL SUMMARY ---------------------

# Summary for Categorical Variable (country_code)
country_summary <- top_20_countries_funding %>%
  summarize(
    n_total = n(),  # Total records
    n_distinct = n_distinct(country_code),  # Unique country codes
    n_missing = sum(is.na(country_code))  # Missing values
  )

print("Categorical Variable: Country Code Summary")
print(country_summary)

# Summary for Numerical Variable (total_funding)

# Prevent scientific notation
options(scipen = 999)

funding_summary <- top_20_countries_funding %>%
  summarize(
    n_total = n(),  
    n_distinct = n_distinct(total_funding),  
    n_missing = sum(is.na(total_funding)),  
    min = min(total_funding, na.rm = TRUE),
    Q1 = quantile(total_funding, 0.25, na.rm = TRUE),
    median = median(total_funding, na.rm = TRUE),
    Q3 = quantile(total_funding, 0.75, na.rm = TRUE),
    max = max(total_funding, na.rm = TRUE),
    mean = mean(total_funding, na.rm = TRUE),
    std_dev = sd(total_funding, na.rm = TRUE)
  )

print("Numerical Variable: Total Funding Summary")
print(funding_summary)


#--------------------------------------------------
# Graph 3

library(dplyr)

# Convert 'seed' funding to numeric (removing commas)
vc_data$seed <- as.numeric(gsub(",", "", vc_data$seed))

# Summary for numerical variable 'seed'
seed_funding_summary <- vc_data %>%
  summarise(
    n_total = n(),  # Total number of observations
    n_distinct = n_distinct(seed, na.rm = TRUE),  # Unique values in seed
    n_missing = sum(is.na(seed)),  # Missing values in seed
    min = min(seed, na.rm = TRUE),
    Q1 = quantile(seed, 0.25, na.rm = TRUE),
    median = median(seed, na.rm = TRUE),
    Q3 = quantile(seed, 0.75, na.rm = TRUE),
    max = max(seed, na.rm = TRUE),
    mean = mean(seed, na.rm = TRUE),
    std_dev = sd(seed, na.rm = TRUE)
  )

# Print results
print(seed_funding_summary)


# Load the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Summary for the 'status' (operating status) categorical variable
status_summary <- vc_data %>%
  summarise(
    n_total = n(),  # Total number of entries
    n_distinct = n_distinct(status),  # Number of distinct categories (should be 3: operating, acquired, closed)
    n_levels = nlevels(factor(status)),  # Number of distinct levels in 'status'
    n_missing = sum(is.na(status))  # Number of missing values in 'status'
  )

# Convert blank strings to NA
vc_data$status[vc_data$status == ""] <- NA

# Now calculate the summary for the 'status' column
status_summary <- vc_data %>%
  summarise(
    n_total = n(),  # Total number of entries
    n_distinct = n_distinct(status),  # Number of distinct categories
    n_levels = nlevels(factor(status)),  # Number of distinct levels in 'status'
    n_missing = sum(is.na(status))  # Number of missing values (NA)
  )

# Display the summary
print(status_summary)







