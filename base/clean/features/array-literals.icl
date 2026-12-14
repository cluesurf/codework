module Main

import StdEnv

primes :: {!Int}
primes = {2, 3, 5, 7, 11}

Start :: (Int, Int, Int)
Start = (size primes, primes.[0], primes.[size primes - 1])
