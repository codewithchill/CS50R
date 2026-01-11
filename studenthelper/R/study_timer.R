study_timer <- function(minutes = NA) {
  if(is.na(minutes) || !is.numeric(minutes) || minutes < 0) {
    warning("Data is of invalid format!")
  } else {
    Sys.sleep(minutes * 60)
    return("Time to take a break!")
  }
}