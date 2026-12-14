NB. Counted for_i. loops step i cleanly across an inclusive generated range.
sum_squares =: 4 : 0
  total =. 0
  for_i. x + i. 1 + y - x do.
    total =. total + *: i
  end.
  total
)

r1 =: 1 sum_squares 5   NB. 55
r2 =: 1 sum_squares 3   NB. 14
ok =: (r1 = 55) *. (r2 = 14)
