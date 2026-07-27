\name{posterior_structure_simulate}
\alias{posterior_structure_simulate}
\title{Simulate a Posterior Distribution over Constrained Pathways}
\usage{
posterior_structure_simulate(
  propensities,
  structure,
  simulations_per_draw = 50L,
  unit_ids = NULL,
  weight_scale = c("odds", "probability", "softmax"),
  temperature = 1,
  seed = 1L,
  keep_membership = FALSE
)
}
\arguments{
  \item{propensities}{Three-dimensional numeric array with dimensions posterior draws by units by states.}
  \item{structure}{A \code{bayes_structure} object created by \code{define_structure()}.}
  \item{simulations_per_draw}{Positive integer giving the number of constrained simulations performed for each posterior draw.}
  \item{unit_ids}{Optional vector of unique identifiers corresponding to the unit dimension.}
  \item{weight_scale}{Character string selecting the transformation applied to propensities: \code{"odds"}, \code{"probability"}, or \code{"softmax"}.}
  \item{temperature}{Positive finite scalar controlling the concentration of transformed weights.}
  \item{seed}{Integer base random seed.}
  \item{keep_membership}{Logical; if \code{TRUE}, retain the membership matrix from every simulated pathway.}
}
\value{A list containing draw-specific state probabilities, posterior mean probabilities, simulation metadata, the structure, and optionally raw membership matrices.}
\description{Propagates posterior propensities through repeated simulations that satisfy exact structural capacities.}
