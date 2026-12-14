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

run_binary_trees <- function(requested) {
  min_depth <- 4L
  effective_max <- max(min_depth + 2L, requested)
  stretch_depth <- effective_max + 1L

  stretch_check <- check_tree(make_tree(stretch_depth))
  long_lived <- make_tree(effective_max)

  depths <- list()
  for (depth in seq.int(min_depth, effective_max, by = 2L)) {
    iterations <- bitwShiftL(1L, effective_max - depth + min_depth)
    total <- 0.0
    for (i in seq_len(iterations)) {
      total <- total + check_tree(make_tree(depth))
    }
    depths[[length(depths) + 1L]] <- list(iterations = iterations, depth = depth, check = total)
  }

  list(
    stretch_depth = stretch_depth,
    stretch_check = stretch_check,
    depths = depths,
    effective_max = effective_max,
    long_check = check_tree(long_lived)
  )
}
