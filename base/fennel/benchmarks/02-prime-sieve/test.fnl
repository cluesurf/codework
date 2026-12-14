(local code (require :code))
(local limit (or (tonumber (. arg 1)) 1000000))
(local (count last-prime total) (code.sieve-primes limit))
(print (string.format "%d %d %.0f" count last-prime total))
