NB. Right-to-left evaluation makes ^ right-associative and binds before unary -.
r1 =: 2 ^ 3 ^ 2    NB. 2 ^ (3 ^ 2) = 512
r2 =: 3 ^ 4        NB. 81
r3 =: - 2 ^ 2      NB. _4 (negates 2 ^ 2)
r4 =: _2 ^ 2       NB. 4 (_2 is a negative literal)

ok =: (r1 = 512) *. (r2 = 81) *. (r3 = _4) *. (r4 = 4)
