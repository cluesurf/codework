-- Immutable values prevent dangling pointers and data races
module MemorySafety where

sumSlice :: [Int] -> Int
sumSlice = foldl (+) 0

main :: IO ()
main = do
  let items = [2, 4, 6]
      total = sumSlice items
      updated = items ++ [8]
  putStrLn ("sum=" ++ show total ++ " len=" ++ show (length updated))
