NB. Dot (.) builds generalized inner products from any reduction and combine pair.
m1 =: 2 2 $ 1 2 3 4
m2 =: 2 2 $ 5 6 7 8
std_mul =: m1 +/ . * m2

a =: 2 2 $ 0 3 2 0
b =: 2 2 $ 1 4 5 2
tropical =: a <./ . + b

ok =: (std_mul -: 2 2 $ 19 22 43 50) *. (tropical -: 2 2 $ 1 4 3 2)
