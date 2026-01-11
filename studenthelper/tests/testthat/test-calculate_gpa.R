test_that("GPA is calculated correctly", {
  grades <- c(4, 3)
  expect_equal(calculate_gpa(grades), 3.5)
  expect_equal(calculate_gpa(c(4, 4, 4)), 4.0)
})

test_that("GPA show warning", {
  expect_warning(calculate_gpa())
  expect_warning(calculate_gpa(NA))
  expect_warning(calculate_gpa(c(NA, 87, 98)))
})