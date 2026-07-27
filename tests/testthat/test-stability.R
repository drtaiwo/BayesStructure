test_that("identical scenario is perfectly stable", {
  p <- matrix(seq(.1, .8, length.out = 8), 4, 2)
  out <- assess_simulation_stability(p, list(same = p), top_k = c(2, 4))
  expect_equal(out$max_abs_difference, 0)
  expect_equal(out$spearman, 1)
  expect_equal(out$status, "PASS")
})
