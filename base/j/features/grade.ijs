NB. Monadic /: returns the 0-based ascending sort permutation for parallel indexing.
scores =: 30 10 20
names =: 'C' ; 'A' ; 'B'

order =: /: scores           NB. 1 2 0
sorted_scores =: order { scores
sorted_names =: order { names

ok =: (order -: 1 2 0) *. (sorted_scores -: 10 20 30) *. (sorted_names -: 'A' ; 'B' ; 'C')
