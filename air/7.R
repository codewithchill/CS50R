library(tidyverse)
load("air.RData")

air <- air |>
  select(source = level_1, pollutant, emissions) |>
  group_by(source, pollutant) |>
  summarize(emissions = sum(emissions), .groups = "drop") |>
  arrange(source, pollutant)

save(air, file = "7.RData")
