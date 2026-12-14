module AnonymousFunctions

makeAdder : Int -> (Int -> Int)
makeAdder step = \value => value + step

result : Int
result = makeAdder 5 7
