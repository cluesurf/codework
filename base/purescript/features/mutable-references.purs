-- Uses purescript-refs (`Effect.Ref`) for explicit mutable reference cells.
module MutableReferences (addFive, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)
import Effect.Ref (Ref)
import Effect.Ref as Ref

addFive :: Ref Int -> Effect Unit
addFive cell = Ref.modify_ (_ + 5) cell

main :: Effect Unit
main = do
  total <- Ref.new 10
  addFive total
  current <- Ref.read total
  logShow current
