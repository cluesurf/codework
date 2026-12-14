module RecursiveBindings (computeFactorial) where

computeFactorial :: Int -> Int
computeFactorial input =
  let factorial :: Int -> Int
      factorial 0 = 1
      factorial n = n * factorial (n - 1)
   in factorial input

main :: IO ()
main = do
  print (computeFactorial 5)
  print (computeFactorial 0)
