module StateThreadEncapsulation (sumMutably, main) where

import Prelude

import Control.Monad.ST as ST
import Control.Monad.ST.Ref as STRef
import Data.Foldable (traverse_)
import Effect (Effect)
import Effect.Console (logShow)

-- ST.run quantifies the region type variable r so STRef cannot escape.
sumMutably :: Array Int -> Int
sumMutably items = ST.run do
  acc <- STRef.new 0
  traverse_ (\n -> STRef.modify (_ + n) acc) items
  STRef.read acc

main :: Effect Unit
main = logShow (sumMutably [ 2, 4, 6 ])
