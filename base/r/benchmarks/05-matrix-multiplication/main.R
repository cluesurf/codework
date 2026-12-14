main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 1L) {
    stop("Usage: main.R <input_file>")
  }

  vals <- scan(args[1L], what = double(), quiet = TRUE)
  n <- as.integer(vals[1L])
  count <- n * n

  a <- matrix(vals[seq.int(2L, 1L + count)], nrow = n, ncol = n, byrow = TRUE)
  b <- matrix(vals[seq.int(2L + count, 1L + 2L * count)], nrow = n, ncol = n, byrow = TRUE)
  c_mat <- a %*% b

  trace_val <- sum(c_mat[cbind(seq_len(n), seq_len(n))])
  sum_val <- sum(c_mat)
  mid <- as.integer(floor(n / 2)) + 1L

  cat(sprintf(
    "size %d\ntrace %.6f\nsum %.6f\ncorners %.6f %.6f %.6f\n",
    n,
    trace_val,
    sum_val,
    c_mat[1L, 1L],
    c_mat[mid, mid],
    c_mat[n, n]
  ))
}

main()
