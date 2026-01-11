calculate_growth_rate <- function(years, visitors) {
  year_diff <- years[length(years)] - years[1]
  visitor_diff <- visitors[length(visitors)] - visitors[1]
  return(visitor_diff/year_diff)
}

predict_visitors <- function(years, visitors, year) {
  growth_rate <- calculate_growth_rate(years, visitors)
  visitors[length(visitors)] + (growth_rate * (year - years[length(years)]))
}

visitors <- read.csv("visitors.csv")
year <- as.integer(readline("Year: "))
predicted_visitors <- predict_visitors(visitors$year, visitors$visitors, year)
cat(paste0(predicted_visitors, " million visitors\n"))
