{-# LANGUAGE LinearTypes #-}
module MemorySafety (OwnedList (..), sumSlice, pushOwned) where

data OwnedList a = OwnedList [a]

sumSlice :: [Int] -> Int
sumSlice = sum

pushOwned :: Int -> OwnedList Int %1 -> OwnedList Int
pushOwned item (OwnedList xs) = OwnedList (xs ++ [item])

main :: IO ()
main = do
  let values = [2, 4, 6]
      total = sumSlice values
      OwnedList grown = pushOwned 8 (OwnedList values)
  print (total, length grown)
