grade_predictor <- function(current = NA, weight = NA, goal = NA) {
  if(is.na(current) || is.na(weight) || is.na(goal)) {
    warning("Data is missing")
    return(NA)
  }
  if(!is.numeric(c(current, weight, goal))) {
    warning("Data is non numeric")
    return(NA)
  }
  return((goal - (current * (1 - weight)))/weight)
}