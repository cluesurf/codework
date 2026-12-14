module PureFunctions (squareSum) where

-- Pure signature forbids IO or global mutation statically in GHC and Liquid Haskell.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

-- Attempting console IO inside a pure function is rejected statically:
-- badSquareSum a b = putStrLn "side effect" >> pure (a * a + b * b)

main :: IO ()
main = print (squareSum 3 4)
