library(stringr)
library(testthat)

test_that("str_length for number of characters", {
  expect_equal(str_length("sp"), 2)
  expect_equal(str_length("sdp"), 3)
  expect_equal(str_length("swarnadeep"), 10)
})

test_that("str_length of missing string is missing", {
  expect_equal(str_length(NA), NA_integer_)
  expect_equal(str_length(c(NA, 1)), c(NA, 1))
  expect_equal(
    str_length(c("i", "like", "programming", NA)),
    c(1, 4, 11, NA)
    )
})

test_that("str_lenght emoji", {
  expect_equal(str_length(c("\u6c49\u5b57", "\U0001f60a")), c(2, 1))
})
test_that("str_lenght test 2", {
  expect_equal(str_length(c("\u00fc", "u\u0308")), c(1,2))
})
