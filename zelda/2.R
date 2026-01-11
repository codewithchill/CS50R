library(tidyverse)
load("zelda.RData")

zelda <- zelda |>
  select(year) |>
  group_by(year) |>
  summarise(releases = n()) |>
  arrange(desc(releases))

save(zelda, file = "2.RData")
