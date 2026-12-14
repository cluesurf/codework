make_tree <- function(depth) {
  if (depth <= 0L) {
    return(list(left = NULL, right = NULL))
  }
  list(left = make_tree(depth - 1L), right = make_tree(depth - 1L))
}

check_tree <- function(node) {
  left <- node[[1L]]
  right <- node[[2L]]
  if (is.null(left) || is.null(right)) {
    return(1.0)
  }
  1.0 + check_tree(left) + check_tree(right)
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  requested <- if (length(args) >= 1L) suppressWarnings(as.integer(args[1L])) else 14L
  if (is.na(requested)) {
    requested <- 14L
  }

  min_depth <- 4L
  effective_max <- max(min_depth + 2L, requested)
  stretch_depth <- effective_max + 1L

  stretch_check <- check_tree(make_tree(stretch_depth))
  cat(sprintf("stretch tree of depth %d\t check: %.0f\n", stretch_depth, stretch_check))

  long_lived <- make_tree(effective_max)

  for (depth in seq.int(min_depth, effective_max, by = 2L)) {
    iterations <- bitwShiftL(1L, effective_max - depth + min_depth)
    total <- 0.0
    for (i in seq_len(iterations)) {
      total <- total + check_tree(make_tree(depth))
    }
    cat(sprintf("%d\t trees of depth %d\t check: %.0f\n", iterations, depth, total))
  }

  long_check <- check_tree(long_lived)
  cat(sprintf("long lived tree of depth %d\t check: %.0f\n", effective_max, long_check))
}

main()
