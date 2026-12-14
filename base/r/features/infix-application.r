`%divides%` <- function(a, b) {
  b %% a == 0L
}

print(3L %divides% 12L)
print(5L %divides% 12L)
