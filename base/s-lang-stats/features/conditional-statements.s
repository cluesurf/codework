record_sign <- function(n, log) {
  if (n > 0) {
    c(log, "pos")
  } else if (n == 0) {
    c(log, "zero")
  } else {
    c(log, "neg")
  }
}

log <- character(0)
log <- record_sign(5, log)
log <- record_sign(0, log)
log <- record_sign(-2, log)
log
