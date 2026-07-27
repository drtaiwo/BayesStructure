test_that("simulation obeys exact capacities", {
  s <- define_structure(8, c(4, 2, 1))
  p <- matrix(0.5, 8, 3)
  z <- simulate_pathway(p, s, seed = 2)
  expect_equal(as.integer(colSums(z$membership)), c(4L, 2L, 1L))
  expect_true(all(z$membership[, 1] >= z$membership[, 2]))
  expect_true(all(z$membership[, 2] >= z$membership[, 3]))
})
