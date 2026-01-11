tsv <- read.delim("tests.tsv")

tsv$gender <- factor(tsv$gender,
       labels = c("Unanswered", "Male", "Female", "Other")
)

sum_extroversion <- (tsv$E1 + tsv$E2 + tsv$E3) / 15
tsv$extroversion <- round(sum_extroversion, digits = 2)

sum_neuroticism <- (tsv$N1 + tsv$N2 + tsv$N3) / 15
tsv$neuroticism <- round(sum_neuroticism, digits = 2)

sum_agreeableness <- (tsv$A1 + tsv$A2 + tsv$A3) / 15
tsv$agreeableness <- round(sum_agreeableness, digits = 2)

sum_conscientiousness <- (tsv$C1 + tsv$C2 + tsv$C3) / 15
tsv$conscientiousness <- round(sum_conscientiousness, digits = 2)

sum_openness <- (tsv$O1 + tsv$O2 + tsv$O3) / 15
tsv$openness <- round(sum_openness, digits = 2)

write.csv(tsv, "analysis.csv", row.names = FALSE)