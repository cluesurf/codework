module Destructuring (Point(..), summarize, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)

data Point = Point Int Int

summarize :: Point -> Tuple String Int -> String
summarize point pair =
  let
    Point x y = point
    Tuple name score = pair
  in
    name <> " scored " <> show score <> " at (" <> show x <> ", " <> show y <> ")"

main :: Effect Unit
main = log (summarize (Point 3 4) (Tuple "Ada" 42))
