make_adder = (offset) ->
  (value) -> value + offset

add_ten = make_adder 10
print add_ten 5
