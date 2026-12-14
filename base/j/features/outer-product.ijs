NB. Dyadic table adverb (u/) applies u to every cross pair of left and right items.
mul_table =: 1 2 3 */ 10 20 30
add_table =: 1 2 +/ 10 20

expected_mul =: 3 3 $ 10 20 30 20 40 60 30 60 90
expected_add =: 2 2 $ 11 21 12 22
ok =: (mul_table -: expected_mul) *. (add_table -: expected_add)
