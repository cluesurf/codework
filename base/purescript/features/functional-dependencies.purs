module FunctionalDependencies (IntList(..), class Collection, firstElement, main) where

import Prelude

import Data.Array (head)
import Data.Maybe (Maybe)
import Effect (Effect)
import Effect.Console (logShow)

newtype IntList = IntList (Array Int)

class Collection c e | c -> e where
  firstElement :: c -> Maybe e

instance Collection IntList Int where
  firstElement (IntList items) = head items

-- A second `instance Collection IntList String` violates `c -> e`.
main :: Effect Unit
main = logShow (firstElement (IntList [ 8, 9 ]))
