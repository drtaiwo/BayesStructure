\name{simulate_pathway}
\alias{simulate_pathway}
\title{Simulate One Ordered Constrained Pathway}
\usage{
simulate_pathway(
  propensities,
  structure,
  unit_ids = NULL,
  weight_scale = c("odds", "probability", "softmax"),
  temperature = 1,
  seed = NULL
)
}
\arguments{
  \item{propensities}{Numeric matrix with units in rows and ordered states in columns.}
  \item{structure}{A \code{bayes_structure} object created by \code{define_structure()}.}
  \item{unit_ids}{Optional vector of unique row identifiers.}
  \item{weight_scale}{Character string selecting the propensity-to-weight transformation.}
  \item{temperature}{Positive finite scalar controlling the concentration of transformed weights.}
  \item{seed}{Optional integer random seed.}
}
\value{An object of class \code{bayes_structure_simulation} containing the membership matrix, selected units at each state, terminal unit or units, and structure.}
\description{Simulates one coherent ordered pathway while enforcing exact capacities at every state.}
