add_one = (x) -> x + 1
square = (x) -> x * x
ops = {add_one, square}

value = 3
for op in *ops
  value = op value

print value
