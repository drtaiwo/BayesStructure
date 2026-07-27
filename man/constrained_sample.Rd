\name{constrained_sample}
\alias{constrained_sample}
\title{Weighted Sampling Without Replacement}
\usage{
constrained_sample(candidates, size, weights, seed = NULL)
}
\arguments{
  \item{candidates}{Vector containing the candidate identifiers.}
  \item{size}{Non-negative integer giving the exact number of candidates to select.}
  \item{weights}{Numeric vector of finite, non-negative sampling weights with one value per candidate.}
  \item{seed}{Optional integer random seed.}
}
\value{A vector containing the selected candidate identifiers.}
\description{Selects an exact number of candidates by weighted sampling without replacement, with safeguards for invalid or zero-sum weights.}
