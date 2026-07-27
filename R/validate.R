#' Validate probabilistic coherence under an ordered structure
#'
#' @param probabilities Matrix or data frame with units in rows and cumulative
#'   state probabilities in columns.
#' @param structure A \code{bayes_structure} object.
#' @param tolerance Numerical tolerance.
#' @return A data frame of checks with class \code{bayes_structure_validation}.
#' @export
validate_probability_structure <- function(probabilities, structure, tolerance = 1e-8) {
  .bs_assert(inherits(structure, "bayes_structure"), "structure must be created by define_structure().")
  p <- .bs_as_probability_matrix(probabilities, "probabilities")
  .bs_assert(nrow(p) == structure$entrants && ncol(p) == structure$n_states,
             "probability dimensions do not match structure.")
  bounds <- all(p >= -tolerance & p <= 1 + tolerance)
  mono <- all(apply(p, 1, function(z) all(diff(z) <= tolerance)))
  sums <- colSums(p)
  rows <- data.frame(
    check = c("Probability bounds", "Within-unit monotonicity", paste0("Capacity sum: ", structure$state_names)),
    observed = c(as.character(bounds), as.character(mono), format(sums, digits = 12)),
    expected = c("TRUE", "TRUE", as.character(structure$capacities)),
    status = c(if (bounds) "PASS" else "FAIL", if (mono) "PASS" else "FAIL",
               ifelse(abs(sums - structure$capacities) <= tolerance, "PASS", "FAIL")),
    stringsAsFactors = FALSE
  )
  class(rows) <- c("bayes_structure_validation", class(rows))
  rows
}

#' @export
print.bayes_structure_validation <- function(x, ...) {
  NextMethod("print", x, row.names = FALSE)
  cat("Overall: ", if (all(x$status == "PASS")) "PASS" else "FAIL", "\n", sep = "")
  invisible(x)
}
