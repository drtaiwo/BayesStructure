library(BayesStructure)

s <- define_structure(
  entrants = 8,
  capacities = c(4, 2, 1),
  state_names = c("Selected 4", "Selected 2", "Terminal")
)

set.seed(2026)
p <- matrix(runif(8 * 3, 0.15, 0.90), nrow = 8)
p <- t(apply(p, 1, cummin))

one <- simulate_pathway(p, s, unit_ids = LETTERS[1:8], seed = 7)
print(one)
