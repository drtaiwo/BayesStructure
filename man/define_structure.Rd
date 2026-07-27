\name{define_structure}
\alias{define_structure}
\title{Define an Ordered Capacity-Constrained Structure}
\usage{
define_structure(
  entrants,
  capacities,
  state_names = NULL,
  name = "Ordered constrained structure"
)
}
\arguments{
  \item{entrants}{Positive integer giving the number of units entering the structure.}
  \item{capacities}{Strictly decreasing vector of positive integers giving the exact number retained at each successive state.}
  \item{state_names}{Optional character vector naming the retained states. Its length must equal the number of capacities.}
  \item{name}{Optional character string providing a descriptive name for the structure.}
}
\value{An object of class \code{bayes_structure}.}
\description{Creates and validates an ordered structure with exact state capacities.}
