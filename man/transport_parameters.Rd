\name{transport_parameters}
\alias{transport_parameters}
\title{Transport Posterior Parameters Between Ordered Structures}
\usage{
transport_parameters(
  draws,
  source_depth = NULL,
  target_depth,
  method = c("linear", "constant")
)
}
\arguments{
  \item{draws}{Numeric matrix, data frame, or three-dimensional array. Rows index posterior draws and source-state columns index ordered states. For arrays, the third dimension indexes parameters.}
  \item{source_depth}{Optional strictly increasing numeric vector giving source-state depths. If \code{NULL}, equally spaced normalized depths are used.}
  \item{target_depth}{Non-decreasing numeric vector of target-state depths lying within the source-depth range.}
  \item{method}{Interpolation method: \code{"linear"} or \code{"constant"}.}
}
\value{A numeric matrix or three-dimensional array with posterior draws evaluated at the target-state depths.}
\description{Interpolates every posterior draw from one ordered structural depth scale to another.}
