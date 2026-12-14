module PointFreeDefinitions (square, sumOfSquares) where

square :: Int -> Int
square x = x * x

sumOfSquares :: [Int] -> Int
sumOfSquares = sum . map square

main :: IO ()
main = do
  print (sumOfSquares [1, 2, 3, 4])
  print (sumOfSquares [3, 4])
