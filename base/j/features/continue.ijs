NB. continue. jumps straight to the next loop iteration when an item is non-positive.
sum_positive =: 3 : 0
  total =. 0
  for_item. y do.
    if. item <: 0 do.
      continue.
    end.
    total =. total + item
  end.
  total
)

r1 =: sum_positive 3 _1 4 _2 5   NB. 12
r2 =: sum_positive _5 _1         NB. 0
ok =: (r1 = 12) *. (r2 = 0)
