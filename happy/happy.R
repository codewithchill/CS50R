rm(list = ls())
years <- as.character(2020:2024)
files <- paste0(years, ".csv")
year_data <- setNames(lapply(files, read.csv), years)
rm(files)

for (year in years) {
  year_data[[year]]$h_index <- year_data[[year]]$gdp +
    year_data[[year]]$support +
    year_data[[year]]$life_expectancy +
    year_data[[year]]$freedom +
    year_data[[year]]$generosity +
    year_data[[year]]$corruption +
    year_data[[year]]$residual
}

user_country <- readline("Enter the country: ")
for (year in years) {
  if (user_country %in% year_data[[year]]$country) {
    index = which(year_data[[year]]$country == user_country)
    h_index <- round(
      year_data[[year]][index, "h_index"],
      digits = 2
    )
    cat(user_country, " (", year, "): ", h_index, "\n",
        sep = "")
  } else {
    cat(user_country, " (", year, "): ", "data unavailable\n", sep = "")
  }
}