# Lists in QMake are space-separated value sequences
primes = 2 3 5 7 11

count = $$size(primes)
head = $$first(primes)
tail = $$last(primes)

message("($$count, $$head, $$tail)")
