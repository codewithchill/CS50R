\name{grade_predictor}
\alias{grade_predictor}
\title{Grade Predictor}
\description{A simple grade predictor for students}
\usage{
grade_predictor(current = NA, weight = NA, goal = NA)
}
\arguments{
  \item{current}{Your current grade}
  \item{weight}{The weight of your grades}
  \item{goal}{Your targeted goal}
}
\value{
Returns the marks required
}
\examples{
grade_predictor(current = 80, weight = 0.5, goal = 90)
}
