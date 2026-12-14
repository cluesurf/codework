NB. Dyadic verbs are called directly in infix position between left and right operands.
divides =: 4 : '0 = x | y'

r1 =: 3 divides 12   NB. 1 (true)
r2 =: 5 divides 12   NB. 0 (false)
ok =: (r1 = 1) *. (r2 = 0)
