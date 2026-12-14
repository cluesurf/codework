module UnitType (recordPing, verifyUnit, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

recordPing :: Effect Unit
recordPing = pure unit

verifyUnit :: Effect Boolean
verifyUnit = do
  done <- recordPing
  pure (done == unit)

main :: Effect Unit
main = do
  ok <- verifyUnit
  logShow ok
