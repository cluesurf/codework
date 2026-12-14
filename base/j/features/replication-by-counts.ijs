NB. Dyadic # replicates each element by its aligned count and drops zero counts.
letters =: 'a' ; 'b' ; 'c'
replicated =: 2 0 3 # letters
nums =: 1 2 # 5 9

ok =: (replicated -: 'a' ; 'a' ; 'c' ; 'c' ; 'c') *. (nums -: 5 9 9)
