getwd()
setwd("C:/Users/mlporter/OneDrive - Coast Guard Academy/3c Year/Spring Semester/Expl Data Analysis/Projects")

getwd()

vc_data <- read.csv("Venture_capital_startup_funding.csv", stringsAsFactors = FALSE)

str(vc_data)
summary(vc_data)

colSums(is.na(df))  # Check missing values in each column
df <- na.omit(df)   # Remove rows with missing values (if needed)

library(dplyr)
library(ggplot2)

df$year <- as.numeric(format(as.Date(df$date, "%Y-%m-%d"), "%Y"))

# Total funding per year
funding_trend <- df %>%
  group_by(year) %>%
  summarize(total_funding = sum(funding_amount, na.rm = TRUE))

# Plot funding trends
ggplot(funding_trend, aes(x = year, y = total_funding)) +
  geom_line(color = "blue") +
  geom_point() +
  labs(title = "Venture Capital Funding Over Time",
       x = "Year", y = "Total Funding ($)")

colnames(df)


str(df$founded_year)
table(df$founded_year)  # Count startups founded per year

sum(is.na(df$founded_year))
df <- df %>% filter(!is.na(founded_year))  # Remove missing years

library(ggplot2)

startup_trend <- df %>%
  group_by(founded_year) %>%
  summarize(count = n())

ggplot(startup_trend, aes(x = founded_year, y = count)) +
  geom_line(color = "blue") +
  geom_point() +
  labs(title = "Number of Startups Founded Over Time",
       x = "Year", y = "Number of Startups")


head(df$funding_total_usd)


# Total Funding Per Year

df$funding_total_usd <- as.numeric(gsub(",", "", df$funding_total_usd))
str(df$funding_total_usd)
unique(df$funding_total_usd)
sum(is.na(df$funding_total_usd))  # Count missing values
df$funding_total_usd <- as.numeric(gsub(",", "", df$funding_total_usd))
summary(df$funding_total_usd)



funding_per_year <- df %>%
  group_by(founded_year) %>%
  summarize(total_funding = sum(funding_total_usd, na.rm = TRUE))


ggplot(funding_per_year, aes(x = founded_year, y = total_funding)) +
  geom_line(color = "darkred") +
  geom_point() +
  labs(title = "Total Funding Over Time",
       x = "Year", y = "Total Funding ($)")


