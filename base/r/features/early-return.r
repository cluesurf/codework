first_even <- function(numbers) {
  for (number in numbers) {
    if (number %% 2L == 0L) {
      return(number)
    }
  }
  -1L
}

print(first_even(c(1L, 3L, 8L, 10L)))
print(first_even(c(1L, 3L, 5L)))
