# Prereqs
# This module will use the ggplot2 package in R to introduce
install.packages("tidyverse")

library(tidyverse)

library(datasets)
iris
glimpse(iris)
# operations are rows / variables are columns

summary(iris) # gives 5 number summary + mean (doesn't include sd)
# for categorical data it counts amount of each option 

# Defining a Graph

library(ggplot2)

# use ggplot2() function to create a graph

ggplot(
  data = iris,
  mapping = aes(x = Petal.Width, y = Petal.Length)
) 

# define plot best suited for data
ggplot(
  data = iris,
  mapping = aes(x = Petal.Width, y = Petal.Length)
) +
  geom_point()

# Separate points by the 'species' variable with the additional 'color'
ggplot(
  data = iris,
  mapping = aes(x = Petal.Width, y = Petal.Length,
                color = Species)
) +
  geom_point()

# Additional Tools

# 5. To add a line to the plot above, add the geometric object geom_smooth
#      inside the new geom. Next, move the "mapping: aesthetic argument to




ggplot(
  data = iris,
  mapping = aes(x = Petal.Width, y = Petal.Length)
) +
  geom_point(mapping = aes(color = Species, shape = Species)) +
  geom_smooth(method = "lm") +
  labs(title = "Petal Length vs. Petal Width in Irises")


# Different Representation
# Creates a linear regression line for each group of species in data 

ggplot(
  data = iris,
  mapping = aes(x = Petal.Width, y = Petal.Length,
                color = Species, shape = Species)
) +  
  geom_point() +
  geom_smooth(method = "lm")


# Histogram
ggplot(iris, aes(x = Petal.Length)) +
  geom_histogram(binwidth = 2)

# Use color to represent the levels of a categorical variable
ggplot(iris, aes(x = Petal.Length, fill = Species)) +
  geom_histogram(binwidth = 2)

# Number of bins you want is typically the square root of the sample size
# binsize = square root of sample size
ggplot(iris, aes(x = Petal.Length, fill = Species)) +
  geom_histogram(binwidth = 0.1)


