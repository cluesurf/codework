module ProperTailRecursion exposing (sample, sumTo)


sumTo : Int -> Int -> Int
sumTo n accumulator =
    if n <= 0 then
        accumulator

    else
        sumTo (n - 1) (accumulator + n)


sample : Int
sample =
    sumTo 100000 0
