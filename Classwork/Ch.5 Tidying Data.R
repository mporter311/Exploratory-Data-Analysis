library(tidyverse)

table1 <- tibble(
  country = c("Afghanistan", "Afghanistan", "Brazil", "Brazil", "China", "China"),
  year = c(1999, 2000, 1999, 2000, 1999, 2000),
  cases = c(745, 2666, 37737, 80488, 212258, 213766),
  population = c(19987071, 20595360, 172006362, 174504898, 127792915272, 1280428583)
)

# Compute Rate per 10,000
table1 <- table1 %>%
  mutate(rate = cases / population * 10000)

# Compute total cases per year
total_cases <- table1 %>%
  group_by(year) %>%
  summarize(total_cases = sum(cases))

# Visualize changes over time
ggplot(table1, aes(x = year, y = cases)) +
  geom_line(aes(group = country), color = 'grey50') +
  geom_point(aes(color = country, shape = country)) +
  scale_x_continuous(breaks = c(1999, 2000)) # x-axis breaks at 1999 and 2000

# Section 2: Pivoting Data

# Using pivot_longer() with the billboard dataset
billboard_longer <- billboard %>%
  pivot_longer(
    cols = starts_with("wk"),
    names_to = "week",
    values_to = "rank",
    values_drop_na = TRUE
  )

# Convert week from character to numeric
billboard_longer <- billboard_longer %>% 
  mutate(week = parse_number(week))

# Visualize song ranks over time
ggplot(billboard_longer, aes(x = week, y = rank, group = track)) +
  geom_line(alpha = 0.25) +
  scale_y_reverse()
