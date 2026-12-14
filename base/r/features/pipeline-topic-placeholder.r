subtract <- function(left, right) {
  left - right
}

remaining_from <- function(amount) {
  amount |> subtract(100L, right = _)
}

print(remaining_from(10L))
print(remaining_from(35L))
