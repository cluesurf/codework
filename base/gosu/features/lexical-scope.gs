var base = 10

function addBase(x : int) : int {
  return x + base
}

function caller() : int {
  var base = 100
  return addBase(5)
}

print(caller())
