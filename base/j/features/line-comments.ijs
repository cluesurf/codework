NB. Full-line comments begin with NB. and run through the end of the line.
double_value =: 3 : 0
  2 * y   NB. multiply input by 2 and return the result
)

r1 =: double_value 6    NB. 12
r2 =: double_value _3   NB. _6
ok =: (r1 = 12) *. (r2 = _6)
