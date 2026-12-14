NB. A 2-verb monadic hook (+ %) evaluates x + (% x) without naming its argument.
add_recip =: + %

r1 =: add_recip 4.0   NB. 4.25
r2 =: add_recip 2.0   NB. 2.5
ok =: (r1 = 4.25) *. (r2 = 2.5)
