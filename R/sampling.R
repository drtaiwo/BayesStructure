#' Weighted sampling without replacement with safeguards
#'
#' @param candidates Vector of candidate identifiers.
#' @param size Number to select.
#' @param weights Non-negative finite weights.
#' @param seed Optional random seed.
#' @return Selected candidate identifiers.
#' @export
constrained_sample <- function(candidates, size, weights, seed = NULL) {
  n <- length(candidates)
  .bs_assert(length(size) == 1L && .bs_is_whole(size) && size >= 0 && size <= n,
             "size must be an integer between zero and length(candidates).")
  .bs_assert(length(weights) == n && is.numeric(weights),
             "weights must be numeric and match candidates.")
  .bs_assert(all(is.finite(weights)) && all(weights >= 0),
             "weights must be finite and non-negative.")
  if (!is.null(seed)) set.seed(seed)
  if (size == 0L) return(candidates[FALSE])
  if (size == n) return(candidates)
  if (sum(weights) <= 0) weights <- rep(1, n)
  sample(candidates, size = as.integer(size), replace = FALSE, prob = weights)
}

.bs_weight_transform <- function(p, method = c("odds", "probability", "softmax"), temperature = 1) {
  method <- match.arg(method)
  .bs_assert(length(temperature) == 1L && is.finite(temperature) && temperature > 0,
             "temperature must be a positive finite scalar.")
  p <- .bs_clip_probability(p)
  if (method == "odds") return((p / (1 - p))^(1 / temperature))
  if (method == "probability") return(p^(1 / temperature))
  z <- stats::qlogis(p) / temperature
  exp(z - max(z))
}
