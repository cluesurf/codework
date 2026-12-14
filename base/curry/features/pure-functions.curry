module PureFunctions (squareSum) where

-- Pure type Int -> Int -> Int statically forbids IO or global state mutation.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

-- Performing console IO inside a pure function fails type checking:
-- impureSquareSum a b = do putStrLn "log"; return (a * a + b * b)

main :: IO ()
main = print (squareSum 3 4)
