\name{cumulative_to_categories}
\alias{cumulative_to_categories}
\title{Convert Cumulative Probabilities to Exclusive Categories}
\usage{
cumulative_to_categories(
  cumulative,
  tolerance = 1e-10,
  check = TRUE
)
}
\arguments{
  \item{cumulative}{Numeric matrix or data frame with units in rows and cumulative state probabilities in columns, ordered from earliest to latest state.}
  \item{tolerance}{Non-negative numerical tolerance used for monotonicity and near-zero checks.}
  \item{check}{Logical; if \code{TRUE}, validate probability bounds and non-increasing cumulative probabilities.}
}
\value{A numeric matrix with one more column than \code{cumulative}, containing mutually exclusive category probabilities.}
\description{Transforms ordered cumulative state probabilities into mutually exclusive category probabilities.}
