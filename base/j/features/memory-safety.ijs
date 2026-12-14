NB. Workaround: reference-counted immutable values prevent dangling slices without GC.
borrow_then_append =: 3 : 0
  vec =. 2 4 6
  slice =. 3 {. vec
  total =. +/ slice
  vec =. vec , 8
  total , # vec
)

summary =: borrow_then_append ''   NB. 12 4
ok =: summary -: 12 4
