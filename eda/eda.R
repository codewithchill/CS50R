library(tidyverse)

academic <- read_csv(
  "academic.csv",
  col_types = cols(.default = "i", Year = "c")
)

p <- academic |>
  ggplot(aes(x = Year, y = Letters)) +
  geom_col(
    aes(fill = Year),
    show.legend = FALSE
  ) +
  scale_y_continuous(limits = c(0,500)) +
  scale_fill_viridis_d() +
  labs(
    x = "Year Distribution",
    y = "Number of Letters",
    title = "Letter Distribution in Boards for Al Ameen Academy"
  ) +
  theme_classic()

ggsave(
  "visualization.png",
  plot = p,
  height = 900,
  width = 1600,
  units = "px"
)
