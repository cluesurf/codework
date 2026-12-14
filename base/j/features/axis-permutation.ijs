NB. Dyadic transpose (|:) permutes tensor axes according to the left index vector.
cube =: 2 3 2 $ 1 + i. 12
permuted =: 1 0 2 |: cube
permuted_shape =: $ permuted

mat =: 2 3 $ 1 2 3 4 5 6
transposed =: 1 0 |: mat
ok =: (permuted_shape -: 3 2 2) *. (transposed -: 3 2 $ 1 4 2 5 3 6)
