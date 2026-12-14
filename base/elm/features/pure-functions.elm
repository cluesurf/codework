module PureFunctions exposing (sample, squareSum)


-- Every Elm function is pure by construction; console output and global
-- mutation cannot occur inside `squareSum`.
squareSum : Int -> Int -> Int
squareSum a b =
    a * a + b * b


sample : Int
sample =
    squareSum 3 4
