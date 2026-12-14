library(parallel)

threaded_sum <- function(left, right) {
  cluster <- makeCluster(2L)
  on.exit(stopCluster(cluster), add = TRUE)

  partials <- parLapply(cluster, list(left, right), sum)
  partials[[1L]] + partials[[2L]]
}

print(threaded_sum(c(1L, 2L, 3L), c(4L, 5L, 6L)))
