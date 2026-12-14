module BlankDiscardIdentifier (secondValue, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log, logShow)

secondValue :: forall a b. Tuple a b -> b
secondValue (Tuple _ second) = second

main :: Effect Unit
main = do
  logShow (secondValue (Tuple 10 42))
  log (secondValue (Tuple "skip" "keep"))
