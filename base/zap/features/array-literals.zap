pub struct Arrays {
  pub fn main(_args :: [String]) -> u8 {
    primes = [2, 3, 5, 7, 11]
    summary = {List.length(primes), primes[0], primes[4]}
    "#{summary}" |> IO.puts()
    0
  }
}
