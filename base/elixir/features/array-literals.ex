defmodule ArrayLiterals do
  def inspect_primes do
    primes = [2, 3, 5, 7, 11]
    {length(primes), hd(primes), List.last(primes)}
  end
end
