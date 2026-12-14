import gleam/list

pub fn inspect_primes() -> #(Int, Int, Int) {
  let primes = [2, 3, 5, 7, 11]
  let assert Ok(first) = list.first(primes)
  let assert Ok(last) = list.last(primes)
  #(list.length(primes), first, last)
}
