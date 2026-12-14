module AnonymousFunctions exposing (addFive, makeAdder, samples)


makeAdder : Int -> (Int -> Int)
makeAdder step =
    \value -> value + step


addFive : Int -> Int
addFive =
    makeAdder 5


samples : ( Int, Int )
samples =
    ( addFive 7
    , makeAdder 10 3
    )
