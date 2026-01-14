# Prerequisites 
# Set several numerical type variables for use in our functions.
a = 1
b = 2
c = 4
d = 8
e = 16
f = 32
g = 64
h = 128
i = 256


# Mathematical Functions
x = sin(pi/2)
print(x)
y = cos(pi) + a
print(y)
z = (x^2) + y + c 
print(z)

# Statistical Measures

# Create a vector containing data or variables for analysis
vec = c(a, b, c, d, e, f, g, h, i)  
# c is function that takes collection of things -- concatenate

#1. Statistical Measures - Center of Data

# Mean
average = mean(vec)
print(average)

# Median
med = median(vec)
print(med)

# extra
# Mode
mode = mode(vec)
print(mode)

# 2. Statistical Measures - Spread of Data

# Range
ran = range(vec)
print(range)

# Create a vector containing data for analysis
pop_width = c(1,2,2,1,4,2,3,5,6,3,2,4,1,2,3,4,2,2,1,4,1,2,3,2,3)
print(pop_width)

sam_width = c(3,1,2,5,3)
print(sam_width)

# Note: use the function sample(population_vector, sample_size) to take a range

# Population and Sample Mean
pop_mean = mean(pop_width)
print(pop_mean)
sam_mean = mean(sam_width)

#Population Variance and Standard Deviation
pop_var = var(pop_width) # Square of the Standard Deviation
print(pop_var)
pop_sd = sd(pop_width) # Square root of the Variance
print(pop_sd)

# Sample Variance and Standard Deviation
sam_var = var(sam_width) # Square of the Standard Deviation
print(sam_var)
sam_sd = sd(sam_width) # Square root of the Variance
print(sam_sd)

