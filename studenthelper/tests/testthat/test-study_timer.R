test_that("Study timer returns the correct completion message", {
  msg <- study_timer(minutes = 0)
  expect_match(msg, "Time to take a break!")
})

test_that("Study timer raises error if error in data", {
  expect_warning(study_timer(NULL))
  expect_warning(study_timer(NA))
  expect_warning(study_timer("fhkf"))
})