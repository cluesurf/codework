module ShortCircuitLogic (safeDivides, probeSideEffect, orEffect, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)
import Effect.Ref (Ref)
import Effect.Ref as Ref

safeDivides :: Int -> Int -> Boolean
safeDivides divisor dividend = divisor /= 0 && mod dividend divisor == 0

probeSideEffect :: Ref Int -> Effect Boolean
probeSideEffect countRef = do
  Ref.modify_ (_ + 1) countRef
  pure true

orEffect :: Effect Boolean -> Effect Boolean -> Effect Boolean
orEffect left right = do
  value <- left
  if value then pure true else right

main :: Effect Unit
main = do
  probeCount <- Ref.new 0
  logShow (safeDivides 0 10)
  shortCircuited <- orEffect (pure true) (probeSideEffect probeCount)
  count <- Ref.read probeCount
  logShow shortCircuited
  logShow count
