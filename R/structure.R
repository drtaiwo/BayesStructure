#' Define an ordered capacity-constrained structure
#'
#' @param entrants Positive integer number of initial units.
#' @param capacities Strictly decreasing positive integer vector giving the
#'   exact number retained at each successive state.
#' @param state_names Optional character vector naming the retained states.
#' @param name Optional descriptive name.
#' @return An object of class \code{bayes_structure}.
#' @export
#' @examples
#' s <- define_structure(48, c(32, 16, 8, 4, 2, 1))
define_structure <- function(entrants, capacities, state_names = NULL,
                             name = "Ordered constrained structure") {
  .bs_assert(length(entrants) == 1L && .bs_is_whole(entrants) && entrants > 0,
             "entrants must be one positive integer.")
  .bs_assert(is.numeric(capacities) && length(capacities) >= 1L,
             "capacities must be a non-empty numeric vector.")
  .bs_assert(all(.bs_is_whole(capacities)) && all(capacities > 0),
             "capacities must contain positive integers.")
  capacities <- as.integer(capacities)
  entrants <- as.integer(entrants)
  .bs_assert(capacities[1L] <= entrants,
             "The first capacity cannot exceed entrants.")
  .bs_assert(all(diff(capacities) < 0),
             "capacities must be strictly decreasing.")
  if (is.null(state_names)) state_names <- paste0("State ", seq_along(capacities))
  .bs_assert(is.character(state_names) && length(state_names) == length(capacities),
             "state_names must have the same length as capacities.")
  .bs_assert(!anyNA(state_names) && all(nzchar(state_names)),
             "state_names must be non-missing and non-empty.")
  out <- list(
    name = as.character(name)[1L], entrants = entrants,
    capacities = capacities, state_names = state_names,
    n_states = length(capacities)
  )
  class(out) <- "bayes_structure"
  out
}

#' @export
print.bayes_structure <- function(x, ...) {
  cat("<bayes_structure>\n")
  cat(" Name:     ", x$name, "\n", sep = "")
  cat(" Entrants: ", x$entrants, "\n", sep = "")
  cat(" Path:     ", paste(c(x$entrants, x$capacities), collapse = " -> "), "\n", sep = "")
  invisible(x)
}

#' Construct normalized state depth
#'
#' @param n_states Number of ordered states.
#' @param from Lower endpoint.
#' @param to Upper endpoint.
#' @return Numeric vector of equally spaced normalized depths.
#' @export
normalized_depth <- function(n_states, from = 0, to = 1) {
  .bs_assert(length(n_states) == 1L && .bs_is_whole(n_states) && n_states >= 1,
             "n_states must be a positive integer.")
  .bs_assert(length(from) == 1L && length(to) == 1L && is.finite(from) && is.finite(to),
             "from and to must be finite scalars.")
  if (n_states == 1L) return(as.numeric(from))
  seq(from = from, to = to, length.out = as.integer(n_states))
}
