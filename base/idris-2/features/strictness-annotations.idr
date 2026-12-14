module StrictnessAnnotations

-- Unannotated parameters in Idris 2 are strict (call-by-value) by default;
-- Lazy marks deferred arguments and force evaluates them explicitly.
strictSum : Int -> List Int -> Int
strictSum accumulator [] = accumulator
strictSum accumulator (x :: xs) = strictSum (accumulator + x) xs

forceThenSum : Lazy Int -> List Int -> Int
forceThenSum start items = strictSum (force start) items

sumResult : Int
sumResult = strictSum 0 [1, 2, 3, 4, 5]
