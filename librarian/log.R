# Load the books data from the csv
books <- read.csv("books.csv")

# Load the authors data from the authors.csv
authors <- read.csv("authors.csv")

# Use of comments for Why, what
file_name <- "answers.txt"

# ---------------Writer---------------

# Code for the reader: writer, The below code tries to get the information
# for the reader's query of Mia Morgan's unique book
# since its only the single book we no need much effort

# Finds the subset of book with author being Mia Morgan
writer_query <- subset(books, author == "Mia Morgan")

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Writer is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n")

# ---------------Musician---------------

# Code for the reader: musician, The below code tries to
# get the information for the reader's query of a music book from the 1613
# since its only the single book we no need much effort
# we simply create a Boolean expression
# the topic to be Music and year is 1613

# Finds the subset of book
writer_query <- subset(books, (topic == "Music" & year == 1613))

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Musician is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n", append = TRUE)

# ---------------Traveler---------------

# Code for the reader: Traveler, The below code tries to get the information
# for the reader's query of a book from the 1775
# as there are two possible authors
# we first create a Boolean expression for two authors
# then look for the book with the year 1775

# Finds the subset of book with two authors
writer_query <- subset(
                        books,
                        author == "Elena Petrova" | author == "Lysandra Silverleaf"
                      )

# Find the subset of book with the year 1975
writer_query <- subset(writer_query, (year == 1775))

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Traveler is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n", append = TRUE)

# ---------------Painter---------------

# Code for the reader: Painter, The below code tries to get the information
# for the reader's query of a book in the topic of art
# published in either 1990 or 1992, but absolutely not 1991
# probably between 200 and 300 pages

# Finds the subset of book with topic of Art
writer_query <- subset( books, topic == "Art")

# Find the subset of book with the year 1990 or 1992
writer_query <- subset(writer_query, year == 1990 | year == 1992)

# Find the subset of book with the pages between 200 and 300 pages
writer_query <- subset(writer_query, pages > 200 & pages  < 300)

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Painter is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n", append = TRUE)

# ---------------Scientist---------------

# Code for the reader: Scientist, The below code tries to get the information
# for the reader's query of a book “Quantum Mechanics” in the title

# Finds the subset of book with topic of Art
index <- grepl("Quantum Mechanics", books$title)
writer_query <- subset(books, index)

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Scientist is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n", append = TRUE)

# ---------------Teacher---------------

# Code for the reader: Teacher, The below code tries to get the information
# for the reader's query of a book on topic of education published in the 1700s
# author hailed from Zenthia

# Get the author
author_name = authors$author[ authors$hometown %in% "Zenthia" ]

# Finds the subset of book with topic of Education
writer_query <- subset(books, topic == "Education")

# Finds the subset of book with author names
writer_query <- subset(writer_query, author %in% author_name)

# Finds the subset of book with 1700s
writer_query <- subset(writer_query, year >= 1700 & year <= 1799)

# get the title
title <- writer_query$title

# concatenate the two strings
final_text <- paste0("The Teacher is looking for: ", title)

# Finally write this to the file
write(final_text, file_name, sep = "\n", append = TRUE)

# -------------------------
