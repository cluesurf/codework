module AssociativeArrays (lookupUpdatedScore) where

import qualified Data.Map.Strict as Map

lookupUpdatedScore :: String -> Maybe Int
lookupUpdatedScore key =
  let scores = Map.fromList [("ada", 95), ("lin", 88), ("sam", 91)]
      updated = Map.insert "lin" 92 scores
   in Map.lookup key updated

main :: IO ()
main = do
  print (lookupUpdatedScore "lin")
  print (lookupUpdatedScore "ada")
