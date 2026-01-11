library(tidyverse)
load("air.RData")

# OR - Lake
air <- air |>
  filter(
    county == "OR - Lake"
  )
save(air, file = "3.RData")
