module PolymorphicRecursion (Nest(..), depth, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

data Nest a
  = Leaf a
  | Branch (Nest (Tuple a a))

depth :: forall a. Nest a -> Int
depth (Leaf _) = 0
depth (Branch nested) = 1 + depth nested

main :: Effect Unit
main = do
  logShow (depth (Leaf 1))
  logShow (depth (Branch (Branch (Leaf (Tuple (Tuple 1 2) (Tuple 3 4))))))
