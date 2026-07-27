#' Simulate one ordered constrained pathway
#'
#' @param propensities Matrix with units in rows and states in columns.
#' @param structure A \code{bayes_structure} object.
#' @param unit_ids Optional identifiers for rows.
#' @param weight_scale Weight transformation: odds, probability, or softmax.
#' @param temperature Positive temperature parameter.
#' @param seed Optional random seed.
#' @return A \code{bayes_structure_simulation} object.
#' @export
simulate_pathway <- function(propensities, structure, unit_ids = NULL,
                             weight_scale = c("odds", "probability", "softmax"),
                             temperature = 1, seed = NULL) {
  weight_scale <- match.arg(weight_scale)
  .bs_assert(inherits(structure, "bayes_structure"), "structure must be created by define_structure().")
  p <- .bs_as_probability_matrix(propensities, "propensities")
  .bs_assert(nrow(p) == structure$entrants, "propensity rows must equal structure entrants.")
  .bs_assert(ncol(p) == structure$n_states, "propensity columns must equal structure states.")
  .bs_assert(all(p >= 0 & p <= 1), "propensities must lie in [0, 1].")
  if (is.null(unit_ids)) unit_ids <- seq_len(nrow(p))
  .bs_assert(length(unit_ids) == nrow(p) && !anyDuplicated(unit_ids),
             "unit_ids must uniquely identify all rows.")
  if (!is.null(seed)) set.seed(seed)
  active <- seq_len(nrow(p))
  membership <- matrix(0L, nrow(p), ncol(p), dimnames = list(as.character(unit_ids), structure$state_names))
  selected <- vector("list", ncol(p)); names(selected) <- structure$state_names
  for (k in seq_len(ncol(p))) {
    w <- .bs_weight_transform(p[active, k], weight_scale, temperature)
    keep <- constrained_sample(active, structure$capacities[k], w)
    membership[keep, k] <- 1L
    selected[[k]] <- unit_ids[keep]
    active <- keep
  }
  out <- list(membership = membership, selected = selected,
              terminal_unit = selected[[length(selected)]], structure = structure)
  class(out) <- "bayes_structure_simulation"
  out
}

#' @export
print.bayes_structure_simulation <- function(x, ...) {
  cat("<bayes_structure_simulation>\n")
  cat(" Terminal unit(s): ", paste(x$terminal_unit, collapse = ", "), "\n", sep = "")
  cat(" Capacities:       ", paste(colSums(x$membership), collapse = ", "), "\n", sep = "")
  invisible(x)
}

#' Simulate a posterior distribution over constrained pathways
#'
#' @param propensities Three-dimensional numeric array with dimensions
#'   posterior draws x units x states, or a function taking a draw index and
#'   returning a units-by-states propensity matrix.
#' @param structure A \code{bayes_structure} object.
#' @param simulations_per_draw Positive integer.
#' @param unit_ids Optional unit identifiers.
#' @param weight_scale Weight transformation.
#' @param temperature Positive temperature.
#' @param seed Base random seed.
#' @param keep_membership Whether to retain every simulated membership array.
#' @return A list containing draw-specific probabilities, posterior means, and
#'   optional raw simulations.
#' @export
posterior_structure_simulate <- function(propensities, structure, simulations_per_draw = 50L,
                                         unit_ids = NULL,
                                         weight_scale = c("odds", "probability", "softmax"),
                                         temperature = 1, seed = 1L,
                                         keep_membership = FALSE) {
  weight_scale <- match.arg(weight_scale)
  .bs_assert(inherits(structure, "bayes_structure"), "structure must be created by define_structure().")
  .bs_assert(.bs_is_whole(simulations_per_draw) && simulations_per_draw >= 1,
             "simulations_per_draw must be a positive integer.")
  if (is.function(propensities)) stop("For version 0.1.0, propensities must be a 3D array.", call. = FALSE)
  .bs_assert(is.array(propensities) && length(dim(propensities)) == 3L,
             "propensities must be a 3D array: draws x units x states.")
  dims <- dim(propensities)
  .bs_assert(dims[2L] == structure$entrants && dims[3L] == structure$n_states,
             "propensity array dimensions do not match structure.")
  .bs_assert(all(is.finite(propensities)) && all(propensities >= 0 & propensities <= 1),
             "propensities must be finite and lie in [0, 1].")
  if (is.null(unit_ids)) unit_ids <- seq_len(dims[2L])
  .bs_assert(length(unit_ids) == dims[2L] && !anyDuplicated(unit_ids), "unit_ids must be unique and match units.")
  M <- dims[1L]; R <- as.integer(simulations_per_draw)
  draw_prob <- array(0, dim = c(M, dims[2L], dims[3L]),
                     dimnames = list(paste0("draw", seq_len(M)), as.character(unit_ids), structure$state_names))
  raw <- if (keep_membership) vector("list", M) else NULL
  for (m in seq_len(M)) {
    count <- matrix(0L, dims[2L], dims[3L])
    if (keep_membership) raw[[m]] <- vector("list", R)
    for (r in seq_len(R)) {
      sim <- simulate_pathway(propensities[m, , ], structure, unit_ids,
                              weight_scale, temperature,
                              seed = as.integer(seed + (m - 1L) * R + r - 1L))
      count <- count + sim$membership
      if (keep_membership) raw[[m]][[r]] <- sim$membership
    }
    draw_prob[m, , ] <- count / R
  }
  list(
    draw_probabilities = draw_prob,
    posterior_mean = apply(draw_prob, c(2, 3), mean),
    simulations_per_draw = R,
    n_draws = M,
    unit_ids = unit_ids,
    structure = structure,
    raw_membership = raw
  )
}
