REBOL [Title: "Array Literals"]

primes: [2 3 5 7 11]
print reduce [length? primes first primes last primes]
