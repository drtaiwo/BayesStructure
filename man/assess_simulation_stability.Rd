\name{assess_simulation_stability}
\alias{assess_simulation_stability}
\title{Assess Simulation Stability Relative to a Reference}
\usage{
assess_simulation_stability(
  reference,
  alternatives,
  ranking_state = ncol(reference),
  top_k = c(5L, 10L, 20L),
  probability_tolerance = 0.01,
  rank_threshold = 0.95,
  topk_threshold = 0.9,
  decreasing = TRUE
)
}
\arguments{
  \item{reference}{Numeric matrix of reference probabilities, with units in rows and states in columns.}
  \item{alternatives}{Non-empty named list of probability matrices having the same dimensions as \code{reference}.}
  \item{ranking_state}{Single integer identifying the state column used to rank units. The default is the final column.}
  \item{top_k}{Integer vector specifying the leading-set sizes for overlap calculations.}
  \item{probability_tolerance}{Maximum permitted absolute probability deviation for a scenario to pass.}
  \item{rank_threshold}{Minimum permitted Spearman rank correlation for a scenario to pass.}
  \item{topk_threshold}{Minimum permitted overlap proportion for every requested top-\emph{k} set.}
  \item{decreasing}{Logical; if \code{TRUE}, larger ranking-state probabilities receive better ranks.}
}
\value{A data frame with one row per alternative scenario and columns for probability deviations, rank correlations, top-\emph{k} overlap, reference-leader rank, and status.}
\description{Compares alternative probability matrices with a reference using probability-deviation, ranking, and leading-set stability measures.}
