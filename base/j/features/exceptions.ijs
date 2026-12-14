NB. throw. unwinds to the enclosing catcht. handler inside a try. block.
parse_positive =: 3 : 0
  normalized =. '_' (I. y = '-') } y
  value =. _1 ". normalized
  if. value <: 0 do.
    throw.
  end.
  value
)

safe_positive =: 3 : 0
  try.
    parse_positive y
  catcht.
    0
  end.
)

r1 =: safe_positive '12'   NB. 12
r2 =: safe_positive '-4'   NB. 0
ok =: (r1 = 12) *. (r2 = 0)
