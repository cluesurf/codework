module PureFunctions (squareSum, result) where

squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

result :: Int
result = squareSum 3 4

-- Performing console IO inside a pure Int signature fails static typechecking:
-- invalidPure a b = do putStrLn "log"; pure (a * a + b * b)
