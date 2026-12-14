module StructuralEquality (Node(..), main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

data Node = Node String (Array Int)

derive instance Eq Node

main :: Effect Unit
main = do
  let left = Node "a" [ 1, 2 ]
  let right = Node "a" [ 1, 2 ]
  let different = Node "a" [ 1, 3 ]
  logShow (left == right)
  logShow (left == different)
