probe_count <- 0L

probe_side_effect <- function() {
  probe_count <<- probe_count + 1L
  TRUE
}

safe_divides <- function(divisor, dividend) {
  divisor != 0L && (dividend %% divisor == 0L)
}

print(safe_divides(0L, 10L))
print(safe_divides(5L, 10L))
print(TRUE || probe_side_effect())
print(probe_count)
