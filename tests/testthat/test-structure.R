test_that("structure validates capacities", {
  s <- define_structure(8, c(4, 2, 1))
  expect_s3_class(s, "bayes_structure")
  expect_equal(s$n_states, 3)
  expect_error(define_structure(8, c(4, 4, 1)))
})

test_that("normalized depths have endpoints", {
  expect_equal(normalized_depth(5), seq(0, 1, length.out = 5))
})
