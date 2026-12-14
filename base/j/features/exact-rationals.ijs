NB. Exact rational literals use r and stay reduced to lowest terms with zero rounding.
rat_sum =: 1r3 + 1r6       NB. 1r2
rat_prod =: 2r3 * 9r4      NB. 3r2

is_rat_type =: (128 = 3!:0 rat_sum) *. (128 = 3!:0 rat_prod)
ok =: (rat_sum = 1r2) *. (rat_prod = 3r2) *. is_rat_type
