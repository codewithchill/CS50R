# Read and load all the necessary data
bus <- read.csv("bus.csv")
rail <- read.csv("rail.csv")

# Add the reliability column
bus$reliability <- (bus$numerator / bus$denominator)
rail$reliability <- (rail$numerator / rail$denominator)

# Bind all the data in a single form
trans <- rbind(bus, rail)

# Clear the extra variables
rm(bus, rail)

#----------Start------------

user_route <- readline("Enter the route: ")

routes <- unique(trans$route)

if (user_route %in% routes) {
  user_routes <- subset(trans, route == user_route)
  peak <- subset(user_routes, peak == "PEAK")
  no_peak <- subset(user_routes, peak == "OFF_PEAK")
  peak_mean_percent <- round(mean(peak$reliability) * 100)
  no_peak_mean_percent <- round(mean(no_peak$reliability) * 100)
  cat("On time ", peak_mean_percent,"% of the time during peak hours\n",
      sep = ""
    )
  cat("On time ", no_peak_mean_percent,"% of the time during off-peak hours\n",
      sep = ""
    )
} else {
  cat("Enter a valid route!\n")
}
# ----------End-------------

rm(list = ls())
