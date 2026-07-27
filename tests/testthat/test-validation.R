test_that("coherent probabilities pass", {
  s <- define_structure(4, c(2, 1))
  p <- rbind(c(.8,.5), c(.7,.3), c(.3,.15), c(.2,.05))
  # rescale columns to exact capacity sums
  p[,1] <- p[,1] * 2 / sum(p[,1]); p[,2] <- p[,2] / sum(p[,2])
  v <- validate_probability_structure(p, s, tolerance = 1e-8)
  expect_true(all(v$status == "PASS"))
})
