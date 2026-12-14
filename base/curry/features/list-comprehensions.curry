module ListComprehensions (evenSquares) where

evenSquares :: [Int] -> [Int]
evenSquares xs = [x * x | x <- xs, x `mod` 2 == 0]

main :: IO ()
main = print (evenSquares [1 .. 10])
