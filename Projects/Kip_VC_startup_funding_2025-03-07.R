getwd()

setwd("C:/Users/mlporter/OneDrive - Coast Guard Academy/3c Year/Spring Semester/Expl Data Analysis/Projects")

getwd()

# Load required libraries
library(cluster)
library(tidyr)
library(dplyr)
library(ggplot2)
library(stats)

# Read the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Check the structure of the data
glimpse(vc_data)

# Ensure 'funding_total_usd' is properly converted to numeric
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))


sum(is.na(vc_data$category_list))

# Ensure there are no NA values after conversion
vc_data <- vc_data %>%
  filter(!is.na(funding_total_usd), !is.na(category_list))  # Remove rows where category_list is NA

# Check for missing category_list values
sum(is.na(vc_data$category_list))

# Separate categories into multiple rows
vc_data_category_list <- vc_data %>%
  separate_rows(category_list, sep = "\\|") %>%
  filter(category_list != "")

# Aggregate total funding per category
category_list_funding <- vc_data_category_list %>%
  group_by(category_list) %>%
  summarize(total_funding = sum(funding_total_usd, na.rm = TRUE)) %>%
  arrange(desc(total_funding))

# Select the top 50 categories with the highest total funding
top_50_category_list_funding <- category_list_funding %>%
  slice_max(order_by = total_funding, n = 50)

# Print the top 50 categories
print(top_50_category_list_funding)

# Check the structure of the data
glimpse(vc_data)

# Ensure 'funding_total_usd' is properly converted to numeric
vc_data$funding_total_usd <- as.numeric(gsub(",", "", vc_data$funding_total_usd))

# Ensure there are no NA values after conversion
vc_data <- vc_data %>%
  filter(!is.na(funding_total_usd))

# Separate categories into multiple rows
vc_data_category_list <- vc_data %>%
  separate_rows(category_list, sep = "\\|") %>%
  filter(category_list != "")

# Aggregate total funding per category
category_list_funding <- vc_data_category_list %>%
  group_by(category_list) %>%
  summarize(total_funding = sum(funding_total_usd, na.rm = TRUE)) %>%
  arrange(desc(total_funding))

# Select the top 50 categories with the highest total funding
top_50_category_list_funding <- category_list_funding %>%
  slice_max(order_by = total_funding, n = 50)

# Print the top 50 categories
print(top_50_category_list_funding)

# Graph 1 Exploratory - Top 50 Category List vs. Total Funding

# Create the visualization
ggplot(top_50_category_list_funding, aes(x = reorder(category_list, total_funding), y = total_funding)) +
  geom_col(fill = "steelblue") +
  scale_y_continuous(labels = comma) +  # Format axis labels to avoid scientific notation
  labs(title = "Top 50 Category List by Total Funding",
       x = "Category List",
       y = "Total Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.5))  # Make x-axis labels vertical

##################################################
# Load required libraries
library(cluster)
library(tidyr)
library(dplyr)
library(ggplot2)
library(scales)  # For formatting axis labels

# Read the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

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
  labs(title = "Top 50 Startup Categories by Number of Startups vs. Total Funding Per",
       x = "Category",
       y = "Total Funding (USD)") +
  theme_minimal()

#############################################
# Sort the data by total funding in descending order and select the top 25
top_25_category_list <- category_list_funding %>%
  arrange(desc(total_funding)) %>%  # Sort by total funding in descending order
  slice_head(n = 25)  # Select the top 25 categories

# Create the Bar Chart with Total Funding for Top 25 Categories and Horizontal X-axis Labels
ggplot(top_25_category_list, aes(x = total_funding, y = reorder(category_list, total_funding))) +
  geom_col(fill = "steelblue") +  # Bar plot for total funding
  scale_x_continuous(labels = scales::comma, expand = c(0, 0), limits = c(0, max(top_25_category_list$total_funding) * 1.2)) +  # Adjust the x-axis scaling
  labs(title = "Top 25 Categories by Total Funding",
       x = "Total Funding (USD)",
       y = "Category") +
  theme_minimal() +
  theme(axis.text.y = element_text(angle = 0, hjust = 1),  # Adjust y-axis labels for readability
        axis.text.x = element_text(angle = 0, hjust = 1),  # Make x-axis labels horizontal
        plot.title = element_text(hjust = 0.5, face = "bold", size = 16))  # Center title, make it bold, and increase size


###################################################
library(ggplot2)
library(scales)

ggplot(top_50_category_list, 
       aes(x = reorder(category_list, num_startups), y = total_funding)) +
  geom_col(fill = "#0073C2FF") +  # Stronger, cleaner color
  scale_y_continuous(labels = comma) +
  coord_flip() +
  labs(
    title = "Top 50 Startup Categories",
    subtitle = "By Number of Startups and Total Funding",
    x = "Startup Category",
    y = "Total Funding (USD)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 11),
    axis.text.y = element_text(size = 10)
  )


###################################################
# Graph 2 Exploratory - Country Code vs Total Funding

ggplot(top_20_countries_funding, aes(x = reorder(country_code, -total_funding), y = total_funding, group = 1)) +
  geom_line(size = 1) +  # Basic line graph without color
  geom_point(size = 3) +  # Points without color
  scale_y_continuous(labels = comma) +  # Format y-axis labels for better readability
  labs(x = "Country Code", y = "Total Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.5))  # Rotate x-axis labels for readability

# Graph 2 Expository Data - Total Funding vs. Top 20 Countries 


# Create top_20_countries_funding variable
top_20_countries_funding <- vc_data %>%
  # Filter out blank country_code where region and state_code are also blank
  filter(!(country_code == "" & region == "" & state_code == "")) %>%
  # Convert funding to numeric and aggregate
  mutate(funding_total_usd = as.numeric(funding_total_usd)) %>%
  group_by(country_code) %>%
  summarise(total_funding = sum(funding_total_usd, na.rm = TRUE)) %>%
  # Remove any remaining NA/blank country codes
  filter(!is.na(country_code) & country_code != "") %>%
  # Get top 20 countries
  arrange(desc(total_funding)) %>%
  head(20)

# Now create the plot using this variable
ggplot(top_20_countries_funding, 
       aes(x = reorder(country_code, -total_funding), 
           y = total_funding, 
           group = 1)) +
  geom_line(color = "steelblue", size = 1.2) +
  geom_point(color = "red", size = 3) +
  geom_text(data = top_20_countries_funding %>% slice_max(total_funding, n = 3),
            aes(label = country_code), vjust = -0.5, size = 5) +
  scale_y_continuous(labels = scales::comma) +
  labs(title = "Top 20 Countries by Total Startup Funding",
       x = "Country Code",
       y = "Total Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

######################################################
ggplot(top_20_countries_funding, 
       aes(x = reorder(country_code, -total_funding), y = total_funding)) +
  geom_line(color = "#0073C2FF", size = 1.2, group = 1) +
  geom_point(color = "#E15759", size = 3) +
  geom_text(
    data = top_20_countries_funding %>% slice_max(total_funding, n = 3),
    aes(label = country_code),
    vjust = -0.5,
    size = 4.5,
    fontface = "bold"
  ) +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Top 20 Countries by Total Startup Funding",
    subtitle = "Measured by Total Venture Capital Raised (USD)",
    x = "Country Code",
    y = "Total Funding (USD)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    plot.title = element_text(face = "bold", size = 14),
    plot.subtitle = element_text(size = 11)
  )


######################################################

# Graph 3 Exploratory - Seed Funding vs. Company Status

# Load required libraries
library(cluster)
library(tidyr)
library(dplyr)
library(ggplot2)
library(scales)  # For formatting axis labels

# Read the data
vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

# Check the structure of the data
glimpse(vc_data)

# Convert 'seed' funding to numeric (removing commas)
vc_data$seed <- as.numeric(gsub(",", "", vc_data$seed))

# Ensure there are no NA values after conversion
vc_data <- vc_data %>%
  filter(!is.na(seed) & seed > 0 & status != "")

# Expand category_list column to separate multiple categories
vc_data_category_list <- vc_data %>%
  separate_rows(category_list, sep = "\\|") %>%
  filter(category_list != "")

# Aggregate funding per sector
category_list_funding <- vc_data_category_list %>%
  group_by(category_list) %>%
  summarize(total_funding = sum(seed, na.rm = TRUE)) %>%
  arrange(desc(total_funding))

# Select the top 50 sectors with the highest total funding
top_50_sectors <- category_list_funding %>%
  top_n(50, wt = total_funding) %>%
  pull(category_list)

# Filter original dataset to only include companies in top 50 sectors
vc_data_top_sectors <- vc_data_category_list %>%
  filter(category_list %in% top_50_sectors)

# Create the boxplot
ggplot(vc_data_top_sectors, aes(x = status, y = seed, fill = status)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_y_continuous(labels = comma) +  # Format y-axis labels
  labs(title = "Seed Funding Distribution by Company Status",
       x = "Company Status",
       y = "Seed Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))  # Rotate x-axis labels for readability



# Graph 3 - Expository of Seed Funding vs. Company Status

# filters out the outliers with seed funding >= 100,000,000

# Remove outliers for 'operating' companies (seed funding >= 100M)
vc_data_top_sectors <- vc_data_top_sectors %>%
  filter(!(status == "operating" & seed >= 100000000))

# Create the boxplot
ggplot(vc_data_top_sectors, aes(x = status, y = seed, fill = status)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_y_continuous(labels = comma) +  # Format y-axis labels
  labs(title = "Seed Funding Distribution by Company Status",
       x = "Company Status",
       y = "Seed Funding (USD)",
       caption = "Note: Seed funding outliers (≥ $100M) for 'operating' companies were removed.") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))  # Rotate x-axis labels for readability


###############################################################
# Calculate an upper threshold (e.g., 95th percentile) to exclude extreme outliers
threshold <- quantile(vc_data_top_sectors$seed, 0.95, na.rm = TRUE)

# Filter out values above this threshold
vc_data_trimmed <- vc_data_top_sectors %>%
  filter(seed <= threshold)

# Create a more readable boxplot
ggplot(vc_data_trimmed, aes(x = status, y = seed, fill = status)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Seed Funding Distribution by Company Status (Excluding Top 5% Outliers)",
    x = "Company Status",
    y = "Seed Funding (USD)",
    caption = "Note: Top 5% of seed funding values were excluded to improve visualization."
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

#############################################################
ggplot(vc_data_top_sectors, aes(x = status, y = seed, fill = status)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_y_log10(labels = comma) +
  labs(
    title = "Seed Funding Distribution by Company Status (Log Scale)",
    x = "Company Status",
    y = "Log(Seed Funding)",
    caption = "Note: Log10 scale used to handle skewed distribution."
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


################################################################
#Graph 4
# Convert 'venture' to numeric
vc_data$venture <- as.numeric(gsub(",", "", vc_data$venture))

# Filter for valid venture data
vc_data_filtered <- vc_data %>%
  filter(!is.na(venture) & venture > 0 & status != "")

# Plot boxplot
ggplot(vc_data_filtered, aes(x = status, y = venture, fill = status)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_y_continuous(labels = scales::comma) +
  labs(title = "Venture Funding Distribution by Company Status",
       x = "Company Status",
       y = "Venture Funding (USD)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


###########
# Convert 'venture' to numeric if not done already
vc_data$venture <- as.numeric(gsub(",", "", vc_data$venture))

# Filter for valid entries
vc_data_filtered <- vc_data %>%
  filter(!is.na(venture) & venture > 0 & status != "")

# Calculate the 95th percentile (top 5% cutoff)
venture_95 <- quantile(vc_data_filtered$venture, 0.95, na.rm = TRUE)

# Remove top 5% outliers
vc_data_trimmed <- vc_data_filtered %>%
  filter(venture <= venture_95)

# Violin plot without extreme outliers
ggplot(vc_data_trimmed, aes(x = status, y = venture, fill = status)) +
  geom_violin(trim = FALSE, scale = "width") +
  scale_y_continuous(labels = scales::comma) +
  labs(title = "Venture Funding by Company Status (Top 5% Removed)",
       x = "Company Status",
       y = "Venture Funding (USD)",
       caption = "Note: Top 5% of venture funding values were removed to improve visibility.") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


####################################
library(ggplot2)
library(dplyr)
library(tidyr)

# Filter necessary data (remove empty sectors and statuses)
status_by_sector <- vc_data_category_list %>%
  filter(category_list != "", status != "") %>%
  group_by(category_list, status) %>%
  summarise(count = n(), .groups = "drop")

# Get top 20 sectors with most companies
top_sectors <- vc_data_category_list %>%
  count(category_list, sort = TRUE) %>%
  top_n(20, n) %>%
  pull(category_list)

# Filter to top sectors
status_by_sector_top <- status_by_sector %>%
  filter(category_list %in% top_sectors)

# Plot
ggplot(status_by_sector_top, aes(x = reorder(category_list, -count), y = count, fill = status)) +
  geom_bar(stat = "identity", position = "stack") +
  coord_flip() +
  labs(title = "Company Status Distribution by Sector (Top 20 Sectors)",
       x = "Sector",
       y = "Number of Companies",
       fill = "Company Status") +
  theme_minimal()


sector_status_summary <- vc_data_category_list %>%
  filter(category_list %in% top_sectors, status %in% c("closed", "operating")) %>%
  group_by(category_list, status) %>%
  summarise(count = n(), .groups = "drop") %>%
  pivot_wider(names_from = status, values_from = count, values_fill = 0) %>%
  mutate(more_closed_than_operating = closed > operating)

# View results
print(sector_status_summary)

library(ggplot2)
library(dplyr)

# Calculate count of startups per sector and status
status_by_sector <- vc_data_category_list %>%
  filter(category_list %in% top_sectors) %>%
  count(category_list, status)

# Plot grouped bars (not stacked)
ggplot(status_by_sector, aes(x = reorder(category_list, -n), y = n, fill = status)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  coord_flip() +
  labs(title = "Startup Status Counts by Sector",
       x = "Sector",
       y = "Number of Startups",
       fill = "Status") +
  theme_minimal() +
  theme(axis.text.y = element_text(size = 8),
        plot.title = element_text(face = "bold", size = 14))



library(dplyr)
library(ggplot2)

# Step 1: Count number of startups per sector and status
sector_status_counts <- vc_data_category_list %>%
  filter(category_list %in% top_sectors) %>%
  count(category_list, status)

# Step 2: Get count of 'operating' per sector for sorting
sector_operating_counts <- sector_status_counts %>%
  filter(status == "operating") %>%
  arrange(desc(n)) %>%
  select(category_list, n)

# Step 3: Create factor levels for category_list sorted by operating count
sector_status_counts$category_list <- factor(sector_status_counts$category_list,
                                             levels = sector_operating_counts$category_list)

# Step 4: Plot grouped bar chart
ggplot(sector_status_counts, aes(x = category_list, y = n, fill = status)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  coord_flip() +
  labs(title = "Startup Status by Sector",
       x = "Sector",
       y = "Number of Startups",
       fill = "Company Status") +
  theme_minimal() +
  theme(axis.text.y = element_text(size = 8),
        plot.title = element_text(face = "bold", size = 14))


