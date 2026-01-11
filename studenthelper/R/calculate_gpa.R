calculate_gpa <- function(data = NULL) {
  if(is.null(data) || any(is.na(data)) || !is.numeric(data)) {
    warning("No input provided or data has NA values!")
  } else {
    sum(data)/length(data)
  }
}