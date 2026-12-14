sum_all = (...) ->
  total = 0
  for v in *{...}
    total += v
  total

print sum_all 1, 2, 3, 4
