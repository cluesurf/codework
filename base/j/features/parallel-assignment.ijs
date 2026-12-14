NB. Multi-target assignment evaluates the full right side before writing both names.
swap =: 3 : 0
  'a b' =. y
  'a b' =. b , a
  a , b
)

swapped =: swap 1 2   NB. 2 1
ok =: swapped -: 2 1
