load("air.RData")

air <- air |>
  select(c(pollutant, emissions)) |>
  group_by(pollutant) |>
  summarise(emissions = sum(emissions)) |>
  arrange(desc(emissions))

save(air, file = "6.RData")
