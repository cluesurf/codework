module ListComprehensions (evenSquares) where

evenSquares :: [Int] -> [Int]
evenSquares xs = [x * x | x <- xs, even x]

main :: IO ()
main = print (evenSquares [1 .. 10])
