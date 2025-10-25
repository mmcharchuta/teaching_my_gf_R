# https://cdsbasel.github.io/rtraining/1_session2.html

# Load necessary libraries
library(ggplot2)
library(dplyr)
library(forcats)
# Load the dataset
taxation = read.csv("taxation.csv")

taxation = taxation %>%
  arrange(year, income_median) %>%
  mutate(quarter = as_factor(quarter))

ggplot(taxation, aes(x = year, y = income_median, color = quarter)) +
  geom_line() +
  geom_point() +
  labs(title = "Inequality in Basel",
       subtitle = "Income development in Basel Quaters",
       x = "Year",
       y = "Median Income",
       caption = "Source: Open Data from Basel City") +
  theme_minimal() +
  theme(
    legend.position = "bottom",
    legend.title = element_blank()
  )

ggsave("income_inequality_basel.png", width = 8, height = 6)
