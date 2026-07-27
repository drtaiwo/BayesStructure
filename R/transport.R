#' Transport posterior parameters between ordered structures
#'
#' Interpolates each posterior draw separately from source depths to target
#' depths. Endpoint preservation is automatic when the target depths share the
#' source endpoints.
#'
#' @param draws Numeric matrix, array, or data frame. Rows are posterior draws
#'   and columns are source states. A three-dimensional array may be supplied
#'   with dimensions draws x source states x parameters.
#' @param source_depth Numeric source-state depths.
#' @param target_depth Numeric target-state depths.
#' @param method Interpolation method, currently \code{"linear"} or
#'   \code{"constant"}.
#' @return A matrix or three-dimensional array with target-state columns.
#' @export
transport_parameters <- function(draws, source_depth = NULL, target_depth,
                                 method = c("linear", "constant")) {
  method <- match.arg(method)
  .bs_assert(is.numeric(target_depth) && length(target_depth) >= 1L && all(is.finite(target_depth)),
             "target_depth must be a finite numeric vector.")
  .bs_assert(all(diff(target_depth) >= 0), "target_depth must be non-decreasing.")

  interp_one <- function(mat) {
    mat <- .bs_as_probability_matrix(mat, "draws")
    ns <- ncol(mat)
    sd <- source_depth %||% normalized_depth(ns)
    .bs_assert(length(sd) == ns && all(is.finite(sd)) && all(diff(sd) > 0),
               "source_depth must be strictly increasing and match source columns.")
    .bs_assert(min(target_depth) >= min(sd) && max(target_depth) <= max(sd),
               "target_depth must lie within the source-depth range.")
    out <- matrix(NA_real_, nrow(mat), length(target_depth))
    for (i in seq_len(nrow(mat))) {
      out[i, ] <- if (method == "linear") {
        stats::approx(sd, mat[i, ], xout = target_depth, method = "linear", ties = "ordered")$y
      } else {
        stats::approx(sd, mat[i, ], xout = target_depth, method = "constant", f = 0.5,
                      ties = "ordered")$y
      }
    }
    colnames(out) <- paste0("target[", seq_along(target_depth), "]")
    out
  }

  `%||%` <- function(x, y) if (is.null(x)) y else x
  if (is.data.frame(draws) || is.matrix(draws)) return(interp_one(draws))
  .bs_assert(is.array(draws) && length(dim(draws)) == 3L,
             "draws must be a matrix/data frame or a 3D array.")
  d <- dim(draws)
  out <- array(NA_real_, dim = c(d[1L], length(target_depth), d[3L]))
  for (j in seq_len(d[3L])) out[, , j] <- interp_one(draws[, , j, drop = FALSE][, , 1L])
  dimnames(out) <- list(dimnames(draws)[[1L]], paste0("target[", seq_along(target_depth), "]"), dimnames(draws)[[3L]])
  out
}
