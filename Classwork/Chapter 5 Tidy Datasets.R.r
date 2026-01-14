library(tidyverse)

table1 <- tibble(
  country = c('Afghanistan','Afghanistan','Brazil','Brazil','China','China'),
  year = c(1999,2000,1999,2000,1999,2000),
  cases = c(745,2666,37737,80488,212258,213766),
  population = c(19987071,20595360,172006362,174504898,1272915272,1280428583)
)
# Compute rate per 10,000
table1 <- table1 %>%
  mutate(rate = cases / population * 10000)

# Compute total cases per year
total_cases <- table1 %>%
  group_by(year) %>%
  summarize(total_cases = sum(cases))

# Visualize changes over time
ggplot(table1, aes(x = year, y = cases)) +
  geom_line(aes(group = country), color = "grey50") +
  geom_point(aes(color = country, shape = country)) +
  scale_x_continuous(breaks = c(1999,2000)) #x-axis breaks at 1999 and 2000

# Section 2: Pivoting Data
# Pivot_longer

# Using pivot_longer() with the billboard data set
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
  geom_line(alpha = 0.25) + # alpha smoothes line
  scale_y_reverse()

# Filter one artist
billboard_filtered <- billboard_longer %>%
  filter(artist == "2 Pac")

# Visualize only 2 pac
ggplot(billboard_filtered, aes(x = week, y = rank, group = track)) +
  geom_line(alpha = 0.25) + # alpha smoothes line
  scale_y_reverse()

# Tidy the who2 dataset
who2_tidy <- who2 %>%
  pivot_longer(
    cols = !(country:year),
    names_to = c("diagnosis", "gender", "age"), 
    names_sep = "_",
    values_to = "count"
  )

# Tidyhing household data
household_tidy <- household %>% 
  pivot_longer(
    cols = !family, 
    names_to = c(".value", "child"), 
    names_sep = "_", 
    values_drop_na = TRUE
  )

# Tidying cms_patient_experience data
cms_patient_experience %>%
  distinct(measure_cd, measure_title)

#Pivot_wider
cms_patient_experience_wider <- cms_patient_experience %>% 
  pivot_wider(
    names_from = measure_cd,
    values_from = prf_rate
  )

cms_patient_experience_wider <- cms_patient_experience %>% 
  pivot_wider(
    id_cols = starts_with("org"),
    names_from = measure_cd,
    values_from = prf_rate
  )


