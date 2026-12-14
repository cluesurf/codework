NB. Workaround: tie verbs into a boxed gerund noun and evoke each via 5!:0.
add_one =: >:
square =: *:
ops =: add_one`square

apply_all =: 4 : 0
  acc =. y
  for_op. x do.
    fn =. op 5!:0
    acc =. fn acc
  end.
  acc
)

result =: ops apply_all 3   NB. 3 -> 4 -> 16
ok =: result = 16
