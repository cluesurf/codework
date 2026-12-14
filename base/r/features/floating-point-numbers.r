circle_area <- function(radius) {
  3.141592653589793 * radius * radius
}

area <- circle_area(2.5)
positive_infinity <- 1.0 / 0.0
not_a_number <- 0.0 / 0.0

print(sprintf("%.15f", area))
print(positive_infinity)
print(is.infinite(positive_infinity))
print(is.nan(not_a_number))
print(isTRUE(not_a_number == not_a_number))
