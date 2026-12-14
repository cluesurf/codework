{-# LANGUAGE LinearTypes #-}
import Data.Unrestricted.Linear (Ur (..))

-- Linear ownership tracks unique access statically without dangling pointers.
readAndUpdate :: [Int] %1 -> (Ur Int, [Int])
readAndUpdate xs = case sumLinear xs of
  (Ur total, owned) -> (Ur total, 99 : owned)

sumLinear :: [Int] %1 -> (Ur Int, [Int])
sumLinear [] = (Ur 0, [])
sumLinear (x : xs) = case sumLinear xs of
  (Ur acc, rest) -> (Ur (x + acc), x : rest)
