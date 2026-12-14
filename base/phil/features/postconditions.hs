module Postconditions (VerifiedAbs, inputValue, resultValue, absVal, samples) where

-- Sealed result carrier guarantees every constructed value satisfies
-- result >= 0 && (result == x || result == -x).
data VerifiedAbs = VerifiedAbs
  { inputValue :: Int
  , resultValue :: Int
  } deriving (Eq, Show)

ensurePost :: Int -> Int -> VerifiedAbs
ensurePost x r
  | r >= 0 && (r == x || r == negate x) = VerifiedAbs x r
  | otherwise = error "postcondition violation"

absVal :: Int -> VerifiedAbs
absVal x
  | x < 0 = ensurePost x (negate x)
  | otherwise = ensurePost x x

samples :: (Int, Int)
samples = (resultValue (absVal (-7)), resultValue (absVal 4))
