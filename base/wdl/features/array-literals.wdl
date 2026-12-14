version 1.1

workflow array_literal_demo {
  Array[Int] primes = [2, 3, 5, 7, 11]

  output {
    Int count = length(primes)
    Int first = primes[0]
    Int last = primes[length(primes) - 1]
  }
}
