module CustomPrecedence

infixl 9 +++

(+++) : Int -> Int -> Int
a +++ b = a * b + 1

firstResult : Int
firstResult = 1 + 2 +++ 3

secondResult : Int
secondResult = 2 +++ 3 + 1
