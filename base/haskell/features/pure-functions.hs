module PureFunctions (squareSum) where

-- Pure signature forbids IO or global state mutation at compile time.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

main :: IO ()
main = print (squareSum 3 4)
