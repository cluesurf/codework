module ScopeExtrusionByClosure

makeAdder : Int -> (Int -> Int)
makeAdder offset = alue => value + offset

addSeven : Int -> Int
addSeven = makeAdder 7

addTen : Int -> Int
addTen = makeAdder 10

twelve : Int
twelve = addSeven 5

fifteen : Int
fifteen = addTen 5
