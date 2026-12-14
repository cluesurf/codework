makeAdder : (Int) ->{} ((Int) ->{} Int)
makeAdder(step) = fn(x) -> x + step

addFive = makeAdder(5)
result = addFive(7)
