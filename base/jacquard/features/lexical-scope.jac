base = 10

addBase : (Int) ->{} Int
addBase(x) = x + base

caller() = {
  let base = 100
  addBase(5)
}

answer = caller()
