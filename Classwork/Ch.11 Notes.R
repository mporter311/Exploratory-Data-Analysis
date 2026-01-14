# Chapter 11. Communication
# R Code Examples

#   Hadley Wickham, Mine Çetinkaya-Rundel, Garrett Grolemund (2023).
#   R for Data Science: Import, Tidy, Transform, Visualize, and Model Data, 2nd Edition.
#   O'Reilly Media, Inc.

# Prerequisites
library(tidyverse)
library(scales)
library(ggrepel)
library(patchwork)
# 11.2 Labels
# Example 1: Adding labels to a plot
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = class)) +
  geom_smooth(se = FALSE) +
  labs(
    x = "Engine displacement (L)",
    y = "Highway fuel economy (mpg)",
    color = "Car type",
    title = "Fuel efficiency generally decreases with engine size",
    subtitle = "Two seaters (sports cars) are an exception because of their light weight",
    caption = "Data from fueleconomy.gov"
  )
# This example demonstrates how to add informative labels to a plot using the labs() function, including axis labels, a title, a subtitle, a color legend label, and a caption [1, 2].

# Example 2: Using mathematical equations as labels
df <- tibble(
  x = 1:10,
  y = cumsum(x^2)
)
ggplot(df, aes(x, y)) +
  geom_point() +
  labs(
    x = quote(x[i]),
    y = quote(sum(x[i]^2, i == 1, n))
  )
# This example shows how to use mathematical equations instead of text strings for plot labels by using quote() [3].

# 11.3 Annotations
# Example 3: Adding text labels to a plot using geom_text()
label_info <- mpg |>
  group_by(drv) |>
  arrange(desc(displ)) |>
  slice_head(n = 1) |>
  mutate(
    drive_type = case_when(
      drv == "f" ~ "front-wheel drive",
      drv == "r" ~ "rear-wheel drive",
      drv == "4" ~ "4-wheel drive"
    )
  ) |>
  select(displ, hwy, drv, drive_type)

ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point(alpha = 0.3) +
  geom_smooth(se = FALSE) +
  geom_text(
    data = label_info, aes(x = displ, y = hwy, label = drive_type),
    fontface = "bold", size = 5, hjust = "right", vjust = "bottom"
  ) +
  theme(legend.position = "none")
# This example demonstrates how to add text labels directly to a plot using geom_text(), customizing the text's appearance and position [4]. It replaces the legend with labels placed directly on the plot [5, 6].

# Example 4: Using geom_label_repel() to avoid overlapping labels
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point(alpha = 0.3) +
  geom_smooth(se = FALSE) +
  geom_label_repel(
    data = label_info, aes(x = displ, y = hwy, label = drive_type),
    fontface = "bold", size = 5, nudge_y = 2
  ) +
  theme(legend.position = "none")
# This example uses geom_label_repel() from the ggrepel package to automatically adjust labels so they don't overlap with each other or data points [7].

# Example 5: Highlighting potential outliers with geom_text_repel()
potential_outliers <- mpg |>
  filter(hwy > 40 | (hwy > 20 & displ > 5))

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  geom_text_repel(data = potential_outliers, aes(label = model)) +
  geom_point(data = potential_outliers, color = "red") +
  geom_point(
    data = potential_outliers,
    color = "red", size = 3, shape = "circle open"
  )
# This example demonstrates how to highlight specific points on a plot with geom_text_repel() and additional point layers [8].

# Example 6: Adding annotations with geom_segment() and arrow()
trend_text <- "Larger engine sizes tend to have lower fuel economy." |>
  str_wrap(width = 30)

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  annotate(
    geom = "label", x = 3.5, y = 38,
    label = trend_text,
    hjust = "left", color = "red"
  ) +
  annotate(
    geom = "segment",
    x = 3, y = 35, xend = 5, yend = 25, color = "red",
    arrow = arrow(type = "closed")
  )
# This example shows how to use annotate() to add text and segments with arrows to highlight trends in the data [9-11].

# 11.4 Scales
# Example 7: Overriding default breaks on the y-axis
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point() +
  scale_y_continuous(breaks = seq(15, 40, by = 5))
# This example demonstrates how to override the default breaks on the y-axis using scale_y_continuous() [12].

# Example 8: Suppressing axis labels and modifying legend labels
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point() +
  scale_x_continuous(labels = NULL) +
  scale_y_continuous(labels = NULL) +
  scale_color_discrete(labels = c("4" = "4-wheel", "f" = "front", "r" = "rear"))
# This example shows how to suppress axis labels and modify legend labels using scale_x_continuous(), scale_y_continuous(), and scale_color_discrete() [13].

# Example 9: Formatting numbers as currency using label_dollar()
ggplot(diamonds, aes(x = price, y = cut)) +
  geom_boxplot(alpha = 0.05) +
  scale_x_continuous(labels = label_dollar())
# This example demonstrates how to format numbers as currency using label_dollar() from the scales package [14].

# Example 10: Formatting y-axis labels as percentages
ggplot(diamonds, aes(x = cut, fill = clarity)) +
  geom_bar(position = "fill") +
  scale_y_continuous(name = "Percentage", labels = label_percent())
# This example shows how to format y-axis labels as percentages using label_percent() from the scales package [15].

# Example 11: Placing the legend at the bottom and modifying the number of rows
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = class)) +
  geom_smooth(se = FALSE) +
  theme(legend.position = "bottom") +
  guides(color = guide_legend(nrow = 2, override.aes = list(size = 4)))
# This example demonstrates how to control the position and appearance of the legend using theme() and guides() [16-18].

# Example 12: Transforming scales using log10
ggplot(diamonds, aes(x = carat, y = price)) +
  geom_bin2d() +
  scale_x_log10() +
  scale_y_log10()
# This example shows how to transform scales using scale_x_log10() and scale_y_log10() instead of doing the transformation in the aesthetic mapping [19, 20].

# Example 13: Using ColorBrewer palettes
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = drv)) +
  scale_color_brewer(palette = "Set1")
# This example demonstrates how to use ColorBrewer palettes for improved color accessibility [20, 21].

# Example 14: Using manual color scales
presidential |>
  mutate(id = 33 + row_number()) |>
  ggplot(aes(x = start, y = id, color = party)) +
  geom_point() +
  geom_segment(aes(xend = end, yend = id)) +
  scale_color_manual(values = c(Republican = "#E81B23", Democratic = "#00AEF3"))
# This example shows how to use scale_color_manual() to define a custom color mapping [22, 23].

# Example 15: Zooming in on a plot using coord_cartesian()
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = drv)) +
  geom_smooth() +
  coord_cartesian(xlim = c(5, 6), ylim = c(10, 25))
# This example demonstrates how to zoom in on a specific region of a plot using coord_cartesian() [24, 25].

# 11.5 Themes
# Example 16: Applying a theme to a plot
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = class)) +
  geom_smooth(se = FALSE) +
  theme_bw()
# This example shows how to apply a built-in theme to a plot using theme_bw() [26].

# Example 17: Customizing theme elements
ggplot(mpg, aes(x = displ, y = hwy, color = drv)) +
  geom_point() +
  labs(
    title = "Larger engine sizes tend to have lower fuel economy",
    caption = "Source: https://fueleconomy.gov."
  ) +
  theme(
    legend.position = c(0.6, 0.7),
    legend.direction = "horizontal",
    legend.box.background = element_rect(color = "black"),
    plot.title = element_text(face = "bold"),
    plot.title.position = "plot",
    plot.caption.position = "plot",
    plot.caption = element_text(hjust = 0)
  )
# This example demonstrates how to customize individual theme elements, such as the legend position, title, and caption [27, 28].

# 11.6 Layout
# Example 18: Combining two plots using the + operator
p1 <- ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  labs(title = "Plot 1")

p2 <- ggplot(mpg, aes(x = drv, y = hwy)) +
  geom_boxplot() +
  labs(title = "Plot 2")

p1 + p2
# This example shows how to combine two plots side by side using the + operator from the patchwork package [29].

# Example 19: Creating a complex plot layout using | and /
p3 <- ggplot(mpg, aes(x = cty, y = hwy)) +
  geom_point() +
  labs(title = "Plot 3")

(p1 | p3) / p2
# This example demonstrates how to create a more complex plot layout using the | and / operators from the patchwork package [30].

# Example 20: Collecting legends and customizing plot heights with patchwork
p1 <- ggplot(mpg, aes(x = drv, y = cty, color = drv)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Plot 1")

p2 <- ggplot(mpg, aes(x = drv, y = hwy, color = drv)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Plot 2")

p3 <- ggplot(mpg, aes(x = cty, color = drv, fill = drv)) +
  geom_density(alpha = 0.5) +
  labs(title = "Plot 3")

p4 <- ggplot(mpg, aes(x = hwy, color = drv, fill = drv)) +
  geom_density(alpha = 0.5) +
  labs(title = "Plot 4")

p5 <- ggplot(mpg, aes(x = cty, y = hwy, color = drv)) +
  geom_point(show.legend = FALSE) +
  facet_wrap(~drv) +
  labs(title = "Plot 5")

(guide_area() / (p1 + p2) / (p3 + p4) / p5) +
  plot_annotation(
    title = "City and highway mileage for cars with different drive trains",
    caption = "Source: https://fueleconomy.gov."
  ) +
  plot_layout(
    guides = "collect",
    heights = c(1, 3, 2, 4)
  ) &
  theme(legend.position = "top")
# This example shows how to collect legends from multiple plots, customize the placement of the legend, and adjust the dimensions of the plots using patchwork [31].