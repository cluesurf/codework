first_even <- function(nums) {
  for (n in nums) {
    if (n %% 2 == 0) {
      return(n)
    }
  }
  -1
}

c(first_even(c(3, 5, 8, 10)), first_even(c(1, 3, 5)))
