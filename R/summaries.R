#' Summarize posterior state probabilities
#'
#' @param x Output from \code{posterior_structure_simulate()} or a 3D array
#'   with dimensions posterior draws x units x states.
#' @param probs Quantiles to report.
#' @param include_mcse Whether to estimate Monte Carlo standard errors of
#'   posterior means using posterior-draw variability.
#' @return A data frame with one row per unit-state combination.
#' @export
summarize_state_probabilities <- function(x, probs = c(0.025, 0.5, 0.975), include_mcse = TRUE) {
  arr <- if (is.list(x) && !is.null(x$draw_probabilities)) x$draw_probabilities else x
  .bs_assert(is.array(arr) && length(dim(arr)) == 3L,
             "x must contain a draws x units x states probability array.")
  .bs_assert(all(probs >= 0 & probs <= 1), "probs must lie in [0, 1].")
  `%||%` <- function(a, b) if (is.null(a)) b else a
  dn <- dimnames(arr)
  unit <- dn[[2L]] %||% as.character(seq_len(dim(arr)[2L]))
  state <- dn[[3L]] %||% paste0("State ", seq_len(dim(arr)[3L]))
  rows <- vector("list", length(unit) * length(state)); z <- 1L
  for (i in seq_along(unit)) for (k in seq_along(state)) {
    v <- arr[, i, k]
    qs <- stats::quantile(v, probs = probs, names = FALSE, na.rm = TRUE)
    row <- data.frame(unit = unit[i], state = state[k], mean = mean(v), median = stats::median(v), sd = stats::sd(v), stringsAsFactors = FALSE)
    for (j in seq_along(probs)) row[[paste0("q", format(probs[j] * 100, trim = TRUE, scientific = FALSE))]] <- qs[j]
    if (include_mcse) row$mcse <- stats::sd(v) / sqrt(length(v))
    rows[[z]] <- row; z <- z + 1L
  }
  do.call(rbind, rows)
}

#' Convert cumulative state probabilities to exclusive categories
#'
#' @param cumulative Matrix or data frame with units in rows and cumulative
#'   state probabilities in columns, ordered from earliest to latest state.
#' @param tolerance Numerical tolerance for monotonicity.
#' @param check Whether to validate bounds and monotonicity.
#' @return Matrix with one additional mutually exclusive category.
#' @export
cumulative_to_categories <- function(cumulative, tolerance = 1e-10, check = TRUE) {
  p <- .bs_as_probability_matrix(cumulative, "cumulative")
  if (check) {
    .bs_assert(all(p >= -tolerance & p <= 1 + tolerance), "cumulative probabilities must lie in [0, 1].")
    .bs_assert(all(apply(p, 1, function(z) all(diff(z) <= tolerance))),
               "cumulative probabilities must be non-increasing across states.")
  }
  out <- cbind(1 - p[, 1L], if (ncol(p) > 1L) p[, -ncol(p), drop = FALSE] - p[, -1L, drop = FALSE], p[, ncol(p)])
  out[abs(out) < tolerance] <- 0
  colnames(out) <- c("Before state 1", paste0("Between state ", seq_len(ncol(p) - 1L), " and ", seq_len(ncol(p) - 1L) + 1L), paste0("At least state ", ncol(p)))
  out
}
