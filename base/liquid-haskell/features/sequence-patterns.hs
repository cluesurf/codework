{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE ViewPatterns #-}

module SequencePatterns (endsSum) where

unsnocList :: [a] -> Maybe ([a], a)
unsnocList [] = Nothing
unsnocList xs = Just (init xs, last xs)

infixl 5 :>

pattern (:>) :: [a] -> a -> [a]
pattern initPart :> lastItem <- (unsnocList -> Just (initPart, lastItem))

endsSum :: [Int] -> Int
endsSum []                         = 0
endsSum [only]                     = only
endsSum (first : (_ :> lastItem))  = first + lastItem
endsSum (first : _)                = first

main :: IO ()
main = do
  print (endsSum [10, 20, 30, 5])
  print (endsSum [9])
  print (endsSum [])
