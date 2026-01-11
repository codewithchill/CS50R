load("air.RData")

air <- air |>
  filter(county == "OR - Lake") |>
  arrange(desc(emissions))

save(air, file = "4.RData")
