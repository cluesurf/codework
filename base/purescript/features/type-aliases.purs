module TypeAliases (Point2D, manhattan, main) where

import Prelude

import Data.Number (abs)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

type Point2D = Tuple Number Number

manhattan :: Point2D -> Number
manhattan (Tuple x y) = abs x + abs y

main :: Effect Unit
main = logShow (manhattan (Tuple 3.0 4.0))
