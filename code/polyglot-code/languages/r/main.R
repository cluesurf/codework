fib <- function(n) {
  a <- 0; b <- 1; out <- numeric(n)
  for (i in seq_len(n)) { out[i] <- a; t <- a + b; a <- b; b <- t }
  out
}
fact <- function(n) if (n <= 1) 1 else n * fact(n - 1)

cat("Hello, World! - Rayyan Anwar\n")
cat("Fibonacci(10):", fib(10), "\n")
cat("Factorial(5):", fact(5), "\n")
