local function inspect_primes()
  local primes = { 2, 3, 5, 7, 11 }
  return #primes, primes[1], primes[#primes]
end

local count, first, last = inspect_primes()
print(count, first, last)
