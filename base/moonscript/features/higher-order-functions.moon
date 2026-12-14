apply_twice = (fn, value) ->
  fn fn value

result = apply_twice ((x) -> x + 3), 4
print result
