believe <- function(text) {
  if (!is.character(text) || length(text) != 1) {
    stop("Input must be a single character string")
  }

  grepl("\\bbelieve\\b", text, ignore.case = TRUE)
}
