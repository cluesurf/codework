NB. Dyadic $ reshapes a flat vector into matrices of arbitrary target dimensions.
flat =: 1 2 3 4 5 6

mat_2x3 =: 2 3 $ flat
mat_3x2 =: 3 2 $ flat

ok =: (($ mat_2x3) -: 2 3) *. (($ mat_3x2) -: 3 2) *. ((, mat_3x2) -: flat)
