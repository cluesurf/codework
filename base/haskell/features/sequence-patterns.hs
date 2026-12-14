{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ViewPatterns #-}
module SequencePatterns (endsSum) where

unsnoc :: [a] -> Maybe ([a], a)
unsnoc [] = Nothing
unsnoc xs = Just (init xs, last xs)

infixl 5 :>

pattern (:>) :: [a] -> a -> [a]
pattern initPart :> lastItem <- (unsnoc -> Just (initPart, lastItem))

endsSum :: [Int] -> Int
endsSum [] = 0
endsSum [only] = only
endsSum (first : (_ :> lastItem)) = first + lastItem
endsSum (first : _) = first

main :: IO ()
main = do
  print (endsSum [10, 20, 30, 5])
  print (endsSum [9])
  print (endsSum [])
