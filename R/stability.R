#' Assess simulation stability relative to a reference
#'
#' @param reference Numeric matrix of reference probabilities, with units in
#'   rows and states in columns.
#' @param alternatives Named list of probability matrices.
#' @param ranking_state State column used for ranking. Defaults to the final
#'   column.
#' @param top_k Integer vector of leading-set sizes.
#' @param probability_tolerance Maximum absolute-deviation criterion.
#' @param rank_threshold Minimum Spearman correlation criterion.
#' @param topk_threshold Minimum overlap criterion applied to each top-k set.
#' @param decreasing Whether larger ranking-state probabilities are better.
#' @return Scenario-level stability data frame.
#' @export
assess_simulation_stability <- function(reference, alternatives,
                                        ranking_state = ncol(reference),
                                        top_k = c(5L, 10L, 20L),
                                        probability_tolerance = 0.01,
                                        rank_threshold = 0.95,
                                        topk_threshold = 0.90,
                                        decreasing = TRUE) {
  ref <- .bs_as_probability_matrix(reference, "reference")
  .bs_assert(is.list(alternatives) && length(alternatives) > 0L,
             "alternatives must be a non-empty named list.")
  if (is.null(names(alternatives))) names(alternatives) <- paste0("scenario_", seq_along(alternatives))
  .bs_assert(length(ranking_state) == 1L && ranking_state %in% seq_len(ncol(ref)),
             "ranking_state must identify one reference column.")
  top_k <- unique(as.integer(top_k[top_k >= 1 & top_k <= nrow(ref)]))
  ref_score <- ref[, ranking_state]
  ref_rank <- .bs_rank(ref_score, decreasing)
  ref_order <- order(ref_score, decreasing = decreasing)
  leader <- ref_order[1L]
  ans <- lapply(seq_along(alternatives), function(j) {
    alt <- .bs_as_probability_matrix(alternatives[[j]], names(alternatives)[j])
    .bs_assert(identical(dim(alt), dim(ref)), "Every alternative must have the same dimensions as reference.")
    d <- alt - ref; ad <- abs(d)
    alt_score <- alt[, ranking_state]
    alt_rank <- .bs_rank(alt_score, decreasing)
    row <- data.frame(
      scenario = names(alternatives)[j],
      max_abs_difference = max(ad),
      mean_abs_difference = mean(ad),
      rmse = sqrt(mean(d^2)),
      spearman = suppressWarnings(stats::cor(ref_rank, alt_rank, method = "spearman")),
      kendall = suppressWarnings(stats::cor(ref_rank, alt_rank, method = "kendall")),
      reference_leader_rank = alt_rank[leader],
      stringsAsFactors = FALSE
    )
    overlaps <- numeric(length(top_k))
    alt_order <- order(alt_score, decreasing = decreasing)
    for (i in seq_along(top_k)) {
      k <- top_k[i]
      overlaps[i] <- length(intersect(ref_order[seq_len(k)], alt_order[seq_len(k)])) / k
      row[[paste0("top", k, "_overlap")]] <- overlaps[i]
    }
    row$status <- if (row$max_abs_difference <= probability_tolerance &&
                      row$spearman >= rank_threshold &&
                      all(overlaps >= topk_threshold)) "PASS" else "REVIEW"
    row
  })
  do.call(rbind, ans)
}
