# BayesStructure 0.1.0

`BayesStructure` provides general tools for Bayesian posterior transport,
ordered capacity-constrained simulation, probabilistic coherence checks, and
Monte Carlo stability assessment.

The package is intentionally application-neutral. It can support tournament
progression, staged selection, ordered qualification systems, constrained
allocation, sequential screening, and other multistage structures.

## Core functions

- `define_structure()`
- `normalized_depth()`
- `transport_parameters()`
- `constrained_sample()`
- `simulate_pathway()`
- `posterior_structure_simulate()`
- `summarize_state_probabilities()`
- `cumulative_to_categories()`
- `validate_probability_structure()`
- `assess_simulation_stability()`

## Minimal example

```r
library(BayesStructure)

structure <- define_structure(
  entrants = 8,
  capacities = c(4, 2, 1),
  state_names = c("Selected 4", "Selected 2", "Terminal")
)

set.seed(10)
p <- matrix(runif(8 * 3, 0.15, 0.90), nrow = 8)
p <- t(apply(p, 1, cummin))

sim <- simulate_pathway(p, structure, unit_ids = LETTERS[1:8], seed = 42)
sim
```

## Development status

Version 0.1.0 is a developer release. The API may evolve before a public
repository or CRAN submission.
