record_sign <- function(n, log) {
  if (n > 0) {
    log <- c(log, "pos")
  } else if (n == 0) {
    log <- c(log, "zero")
  } else {
    log <- c(log, "neg")
  }
  log
}

print(record_sign(4, character(0)))
print(record_sign(0, character(0)))
print(record_sign(-9, character(0)))
