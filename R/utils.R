.bs_assert <- function(ok, message) {
  if (!isTRUE(ok)) stop(message, call. = FALSE)
}

.bs_is_whole <- function(x, tol = sqrt(.Machine$double.eps)) {
  is.finite(x) & abs(x - round(x)) < tol
}

.bs_clip_probability <- function(x, eps = 1e-10) {
  pmin(pmax(x, eps), 1 - eps)
}

.bs_as_probability_matrix <- function(x, name = "probabilities") {
  if (is.data.frame(x)) x <- as.matrix(x)
  .bs_assert(is.matrix(x), paste0(name, " must be a numeric matrix or data frame."))
  storage.mode(x) <- "double"
  .bs_assert(all(is.finite(x)), paste0(name, " must contain only finite values."))
  x
}

.bs_rank <- function(x, decreasing = TRUE) {
  rank(if (decreasing) -x else x, ties.method = "average")
}
