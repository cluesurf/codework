NB. Monadic verbs apply in prefix position before their right-hand operand.
compute_scaled =: 3 : '*/ (+/ 2 {. y) , {: y'

r1 =: compute_scaled 3 4 5   NB. 35
r2 =: compute_scaled 2 6 3   NB. 24
ok =: (r1 = 35) *. (r2 = 24)
