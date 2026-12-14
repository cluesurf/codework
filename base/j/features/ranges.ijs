NB. i. generates a bounded progression scaled and shifted to any start, stop, step.
step_range =: 3 : 0
  'start stop step' =. y
  count =. 1 + <. (stop - start) % step
  start + step * i. count
)

sum_even_range =: +/ @: step_range

total =: sum_even_range 2 10 2   NB. 30
ok =: total = 30
