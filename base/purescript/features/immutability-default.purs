module ImmutabilityDefault (base, next, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)
import Effect.Ref as Ref

base :: Int
base = 10

next :: Int
next = base + 5

main :: Effect Unit
main = do
  counter <- Ref.new 0
  Ref.modify_ (_ + 1) counter
  Ref.modify_ (_ + 1) counter
  count <- Ref.read counter
  logShow base
  logShow next
  logShow count
