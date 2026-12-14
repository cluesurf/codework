NB. Enable assertion checking (9!:35) and guard positive_ratio with assert.
9!:35 (1)

positive_ratio =: 4 : 0
  assert. y > 0
  x % y
)

r1 =: 10 positive_ratio 2   NB. 5
caught =: 3 : 0
  try.
    10 positive_ratio 0
    0
  catch.
    1
  end.
)

ok =: (r1 = 5) *. (caught '' = 1)
