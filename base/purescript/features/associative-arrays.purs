-- Uses purescript-ordered-collections (`Data.Map`) for string-keyed maps.
module AssociativeArrays (lookupUpdatedScore, main) where

import Prelude

import Data.Map (Map)
import Data.Map as Map
import Data.Maybe (Maybe)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

updatedScores :: Map String Int
updatedScores =
  let
    initial = Map.fromFoldable
      [ Tuple "ada" 95
      , Tuple "lin" 88
      , Tuple "sam" 91
      ]
  in
    Map.insert "lin" 92 initial

lookupUpdatedScore :: String -> Maybe Int
lookupUpdatedScore key = Map.lookup key updatedScores

main :: Effect Unit
main = do
  logShow (lookupUpdatedScore "lin")
  logShow (lookupUpdatedScore "ada")
