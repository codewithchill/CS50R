library(testthat)
source("believe.R")

test_that("believe detects the word believe", {
  expect_true(believe("I believe in you"))
})

test_that("believe is case insensitive", {
  expect_true(believe("I BELIEVE this will work"))
})

test_that("believe returns false when word is absent", {
  expect_false(believe("I trust you"))
})

test_that("believe handles empty strings", {
  expect_false(believe(""))
})

test_that("believe only accepts character input", {
  expect_error(believe(123))
})
