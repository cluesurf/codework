makeAdder = (step) ->
  (value) -> value + step

addFive = makeAdder 5
console.log addFive 7
