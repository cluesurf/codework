module Currying exposing (double, multiply, sample)


multiply : Int -> Int -> Int
multiply a b =
    a * b


double : Int -> Int
double =
    multiply 2


sample : Int
sample =
    double 9
