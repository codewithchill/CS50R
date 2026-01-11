# Load the necessary libraries
library(tidyverse)

# Read the csv file
zelda <- read_csv("zelda.csv")

# Pivot the data with title and release at the same place
zelda <- pivot_wider(
  zelda,
  id_cols = c(title, release),
  names_from = role,
  values_from = names
)

# Break release to year and systems
split_release <- str_split(zelda$release, pattern = " - ")

years <- c()
for (i in 1:length(split_release)) {
  years <- c(years, split_release[[i]][1])
}
zelda$year <- years
zelda$year <- as.numeric(zelda$year)

systems <- c()
for (i in 1:length(split_release)) {
  systems <- c(systems, split_release[[i]][2])
}
zelda$system <- systems
# -------------------

# Remove the release column
zelda <- select(zelda, !c(release))
zelda <- select(zelda,
                c(
                  title,
                  year,
                  system,
                  directors = Directors,
                  producers = Producers,
                  designers = Designers,
                  programmers = Programmers,
                  writers = Writers,
                  composers = Composers,
                  artists = Artists,
                )
              )

save(zelda, file = "zelda.RData")
