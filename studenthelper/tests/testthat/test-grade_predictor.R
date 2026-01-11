test_that("Grade predictor returns correct needed score", {
  expect_equal(
    grade_predictor(current = 80, weight = 0.5, goal = 90),
    100
  )
})

test_that("Grade predictor warns for no data", {
  expect_warning(grade_predictor())
  expect_warning(grade_predictor(current = 99))
  expect_warning(grade_predictor(weight = 99))
})

test_that("Grade predictor warns for non numeric data", {
  expect_warning(grade_predictor(current = "dd"))
})