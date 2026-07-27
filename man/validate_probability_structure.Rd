\name{validate_probability_structure}
\alias{validate_probability_structure}
\title{Validate Probability Coherence under an Ordered Structure}
\usage{
validate_probability_structure(
  probabilities,
  structure,
  tolerance = 1e-8
)
}
\arguments{
  \item{probabilities}{Numeric matrix or data frame with units in rows and cumulative state probabilities in columns.}
  \item{structure}{A \code{bayes_structure} object created by \code{define_structure()}.}
  \item{tolerance}{Non-negative numerical tolerance used for probability bounds, monotonicity, and capacity-sum checks.}
}
\value{A data frame of validation checks with class \code{bayes_structure_validation}.}
\description{Checks probability bounds, within-unit monotonicity, and agreement between stage-probability sums and exact structural capacities.}
