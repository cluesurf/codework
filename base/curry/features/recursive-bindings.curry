module RecursiveBindings (computeFactorial) where

computeFactorial :: Int -> Int
computeFactorial input =
  let factorial n =
        if n <= 1
          then 1
          else n * factorial (n - 1)
  in factorial input

main :: IO ()
main = do
  print (computeFactorial 5)
  print (computeFactorial 0)
