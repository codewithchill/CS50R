data_file <- readline("Enter your file: ")
pit_data <- read.csv(data_file)

cat("The total number of pit stops: ", nrow(pit_data), "\n")
cat("The duration of the shortest pit stop: ", min(pit_data$time), "\n")
cat("The duration of the longest pit stop: ", max(pit_data$time), "\n")
cat("The total time spent on pit stops during the race, across all racers: ",
    sum(pit_data$time), "\n")