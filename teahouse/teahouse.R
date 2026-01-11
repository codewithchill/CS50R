choice <- c("green", "chamomile", "black", "rooibos")
choice_mat <- matrix(choice,
                     ncol = 2,
                     nrow = 2,
                     dimnames = list(c("Yes", "No"), c("Light", "Bold"))
                    )

#---------------

flavour <- readline("Enter your flavour: ")
caffeine <- readline("Caffeine choice: ")

if ((flavour == "Light" | flavour == "Bold") &
    (caffeine == "Yes" | caffeine == "No")) {
  cat("You might like ", choice_mat[caffeine, flavour], " tea\n", sep = "")
} else {
  cat("Enter a valid option:\n")
  cat("Flavour: Light/Bold\n")
  cat("Caffeine: Yes/No\n")
}
