make_adder = (step) ->
  (value) -> value + step

add_five = make_adder 5
print add_five 7
