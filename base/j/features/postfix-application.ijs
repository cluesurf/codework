NB. Adverbs apply in postfix position immediately after their left operand.
add_pair =: 1 : '+/ m'
mul_pair =: 1 : '*/ m'

compute_scaled =: 3 : '(((0 1 { y) add_pair) , 2 { y) mul_pair'

r1 =: compute_scaled 3 4 5   NB. 35
r2 =: compute_scaled 2 6 3   NB. 24
ok =: (r1 = 35) *. (r2 = 24)
