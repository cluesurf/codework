NB. Space-separated numbers form a flat numeric array literal directly in source.
primes =: 2 3 5 7 11

inspect_primes =: 3 : '(# y) , ({. y) , ({: y)'

summary =: inspect_primes primes   NB. 5 2 11
ok =: summary -: 5 2 11
