test_that("transport preserves endpoints", {
  x <- rbind(c(1, 2, 3), c(4, 5, 6))
  y <- transport_parameters(x, target_depth = normalized_depth(5))
  expect_equal(y[, 1], x[, 1])
  expect_equal(y[, 5], x[, 3])
})
