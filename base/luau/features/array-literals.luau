--!strict
local function inspectPrimes(): (number, number, number)
  local primes = { 2, 3, 5, 7, 11 }
  return #primes, primes[1], primes[#primes]
end

local count, first, last = inspectPrimes()
assert(count == 5 and first == 2 and last == 11)
print(count, first, last)
