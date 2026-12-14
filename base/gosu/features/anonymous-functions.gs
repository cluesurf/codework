function makeAdder(step : int) : block(int) : int {
  return \ value -> value + step
}

var addFive = makeAdder(5)
print(addFive(7))
print(makeAdder(10)(3))
