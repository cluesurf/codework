module Primes {
  fun summarize : Tuple(Number, Number, Number) {
    let primes = [2, 3, 5, 7, 11]
    let count = Array.size(primes)
    let first = Array.first(primes) |> Maybe.withDefault(0)
    let last = Array.last(primes) |> Maybe.withDefault(0)
    {count, first, last}
  }
}
