def inspect_primes : {Int32, Int32, Int32}
  primes = [2, 3, 5, 7, 11]
  {primes.size, primes.first, primes.last}
end

puts inspect_primes.inspect
