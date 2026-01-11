library(tidyverse)

swift <- read_file("lyrics/swift.txt")
swift <- gsub("[(),\"?]", "", swift)
swift <- tolower(swift)
swift <- str_split(swift, "\n")
swift <- swift[[1]]
swift <- swift[!swift == ""]
swift <- str_flatten(swift, collapse = " ") |>
  str_squish() |>
  str_split(" ")
swift <- swift[[1]]
word <- unique(swift) |> sort()

count <- c()

for (each in word) {
  count <- c(count, length(swift[swift == each]))
}
rm(each)


swift_table <- data.frame(word, count)
swift_table <- arrange(swift_table, desc(count)) |>
  filter(count > 3)


p <- ggplot(
  swift_table,
  aes(
    x = word,
    y = count
  )
) +
  geom_col(
    aes(
      x = str_to_title(word),
      fill = word,
    ),
    show.legend = FALSE
  ) +
  scale_y_continuous(limits = c(0,30)) +
  scale_fill_viridis_d("Word") +
  labs(
    x = "Words",
    y = "Count",
    title = "Word Count in Swift Lyrics"
  ) +
  theme_bw() +
  theme(axis.text.x = element_text(
    angle = 90,
    vjust = 0.5,
    hjust = 1
  )
  )
ggsave("lyrics.png", plot = p)
