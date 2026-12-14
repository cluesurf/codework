module PureFunctions

squareSum : Int -> Int -> Int
squareSum a b = a * a + b * b

result : Int
result = squareSum 3 4

-- Calling `putStrLn` inside `squareSum` is rejected statically because
-- its return type is `Int` rather than `IO Int`.
