# Chapter 09. Visualize
# R Code Examples

#   Hadley Wickham, Mine Çetinkaya-Rundel, Garrett Grolemund (2023).
#   R for Data Science: Import, Tidy, Transform, Visualize, and Model Data, 2nd Edition.
#   O'Reilly Media, Inc.

# Prerequisites
library(tidyverse)

# Section 9.2: Aesthetic Mappings
# Example 1
ggplot(mpg, aes(x = displ, y = hwy, color = class)) + geom_point()
# Explanation: This scatterplot shows the relationship between engine displacement (displ) and highway miles per gallon (hwy), with different car classes represented by different colors.

# Example 2
ggplot(mpg, aes(x = displ, y = hwy, shape = class)) + geom_point()
# Explanation: This scatterplot uses different shapes to represent different car classes, highlighting how shape can be used as an aesthetic mapping.

# Example 3
ggplot(mpg, aes(x = displ, y = hwy, size = class)) + geom_point()
# Explanation: This scatterplot maps car classes to the size of the points, demonstrating how size can be used to represent categorical data.

# Example 4
ggplot(mpg, aes(x = displ, y = hwy, alpha = class)) + geom_point()
# Explanation: This scatterplot uses transparency (alpha) to represent different car classes, showing how alpha can be used as an aesthetic mapping.

# Example 5
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point(color = "blue")
# Explanation: This scatterplot sets all points to blue, demonstrating how to manually set the color aesthetic without mapping it to a variable.

# Section 9.3: Geometric Objects
# Example 1
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point()
# Explanation: This scatterplot uses points to represent the data, showing the basic use of geom_point.

# Example 2
ggplot(mpg, aes(x = displ, y = hwy)) + geom_smooth()
# Explanation: This plot adds a smooth line to the scatterplot, showing the trend in the data using geom_smooth.

# Example 3
ggplot(mpg, aes(x = displ, y = hwy, shape = drv)) + geom_smooth()
# Explanation: This plot uses different shapes for different drive types (drv), demonstrating how to map a variable to the shape aesthetic in geom_smooth.

# Example 4
ggplot(mpg, aes(x = displ, y = hwy, linetype = drv)) + geom_smooth()
# Explanation: This plot uses different line types for different drive types, showing how to map a variable to the linetype aesthetic in geom_smooth.

# Example 5
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) + geom_point() + geom_smooth(aes(linetype = drv))
# Explanation: This plot combines points and smooth lines, with different colors and line types for different drive types, demonstrating how to layer multiple geoms.

# Example 6
ggplot(mpg, aes(x = displ, y = hwy)) + geom_smooth()
# Explanation: This plot shows a smooth line for the entire dataset, demonstrating the default behavior of geom_smooth.

# Example 7
ggplot(mpg, aes(x = displ, y = hwy)) + geom_smooth(aes(group = drv))
# Explanation: This plot shows separate smooth lines for each drive type, demonstrating how to use the group aesthetic in geom_smooth.

# Example 8
ggplot(mpg, aes(x = displ, y = hwy)) + geom_smooth(aes(color = drv), show.legend = FALSE)
# Explanation: This plot shows smooth lines for each drive type without a legend, demonstrating how to control the display of the legend.

# Example 9
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point(aes(color = class)) + geom_smooth()
# Explanation: This plot combines points colored by car class with a smooth line, demonstrating how to layer geoms with different aesthetics.

# Example 10
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point() + geom_point(data = mpg %>% filter(class == "2seater"), color = "red") + geom_point(data = mpg %>% filter(class == "2seater"), shape = "circle open", size = 3, color = "red")
# Explanation: This plot highlights two-seater cars with red points and open circles, demonstrating how to use local data and aesthetics in layers.

# Example 11
ggplot(mpg, aes(x = hwy)) + geom_histogram(binwidth = 2)
# Explanation: This histogram shows the distribution of highway miles per gallon, demonstrating the use of geom_histogram.

# Example 12
ggplot(mpg, aes(x = hwy)) + geom_density()
# Explanation: This density plot shows the distribution of highway miles per gallon, demonstrating the use of geom_density.

# Example 13
ggplot(mpg, aes(x = hwy)) + geom_boxplot()
# Explanation: This boxplot shows the distribution of highway miles per gallon, highlighting potential outliers, and demonstrating the use of geom_boxplot.

# Example 14
library(ggridges)
ggplot(mpg, aes(x = hwy, y = drv, fill = drv, color = drv)) + geom_density_ridges(alpha = 0.5, show.legend = FALSE)
# Explanation: This ridgeline plot shows the density of highway miles per gallon for different drive types, demonstrating the use of geom_density_ridges from the ggridges package.

# Section 9.4: Facets
# Example 1
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point() + facet_wrap(~cyl)
# Explanation: This code creates a scatterplot of displ vs. hwy and facets the plot by the number of cylinders (cyl), creating a separate subplot for each cylinder count.

# Example 2
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point() + facet_grid(drv ~ cyl)
# Explanation: This code creates a scatterplot of displ vs. hwy and facets the plot into a grid based on drive type (drv) and the number of cylinders (cyl).

# Example 3
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point() + facet_grid(drv ~ cyl, scales = "free_y")
# Explanation: This code creates a scatterplot of displ vs. hwy, facets the plot into a grid based on drv and cyl, and allows the y-axis to have different scales for each facet.

# Section 9.5: Statistical Transformations
# Example 1
ggplot(diamonds, aes(x = cut)) + geom_bar()
# Explanation: This bar chart shows the count of diamonds for each cut quality, using stat_count() to calculate the counts.

# Example 2
diamonds %>% count(cut) %>% ggplot(aes(x = cut, y = n)) + geom_bar(stat = "identity")
# Explanation: This code calculates the count of diamonds for each cut quality and then creates a bar chart using the raw counts (stat = "identity").

# Example 3
ggplot(diamonds, aes(x = cut, y = after_stat(prop), group = 1)) + geom_bar()
# Explanation: This bar chart shows the proportion of diamonds for each cut quality, using after_stat(prop) to calculate proportions.

# Example 4
ggplot(diamonds) + stat_summary(aes(x = cut, y = depth), fun.min = min, fun.max = max, fun = median)
# Explanation: This plot uses stat_summary() to display the minimum, maximum, and median depth for each cut quality.

# Section 9.6: Position Adjustments
# Example 1
ggplot(mpg, aes(x = drv, fill = class)) + geom_bar()
# Explanation: This bar chart shows the count of cars for each drive type (drv), with bars filled by car class (class), using the default stacking position.

# Example 2
ggplot(mpg, aes(x = drv, fill = class)) + geom_bar(position = "dodge")
# Explanation: This bar chart shows the count of cars for each drive type, with bars placed side by side (position = "dodge"), making it easier to compare counts across classes.

# Example 3
ggplot(mpg, aes(x = displ, y = hwy)) + geom_point(position = "jitter")
# Explanation: This scatterplot adds random noise to the points (position = "jitter") to avoid overplotting and make the distribution of data points clearer.

# Section 9.7: Coordinate Systems
# Example 1
nz <- map_data("nz")
ggplot(nz, aes(x = long, y = lat, group = group)) + geom_polygon(fill = "white", color = "black") + coord_quickmap()
# Explanation: This code creates a map of New Zealand with the correct aspect ratio using coord_quickmap.

# Example 2
bar <- ggplot(data = diamonds) + geom_bar(mapping = aes(x = clarity, fill = clarity), show.legend = FALSE, width = 1) + theme(aspect.ratio = 1)
bar + coord_polar()
# Explanation: This code creates a Coxcomb chart (a type of pie chart) using polar coordinates with coord_polar().