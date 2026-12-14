NB. return. exits the enclosing explicit verb immediately upon finding a match.
first_even =: 3 : 0
  for_num. y do.
    if. 0 = 2 | num do.
      num return.
    end.
  end.
  _1
)

r1 =: first_even 1 3 8 10   NB. 8
r2 =: first_even 1 3 5      NB. _1
ok =: (r1 = 8) *. (r2 = _1)
