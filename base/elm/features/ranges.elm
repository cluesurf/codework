module Ranges exposing (sample, steppedRange, sumEvenRange)


steppedRange : Int -> Int -> Int -> List Int
steppedRange start stop step =
    if step <= 0 || start > stop then
        []

    else
        List.range 0 ((stop - start) // step)
            |> List.map (\index -> start + index * step)


sumEvenRange : Int -> Int -> Int -> Int
sumEvenRange start stop step =
    steppedRange start stop step
        |> List.sum


sample : Int
sample =
    sumEvenRange 2 10 2
