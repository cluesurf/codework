module GenericTypes (firstOrDefault, main) where

import Prelude

import Data.Array (head)
import Data.Maybe (fromMaybe)
import Effect (Effect)
import Effect.Console (log, logShow)

firstOrDefault :: forall a. Array a -> a -> a
firstOrDefault items fallback = fromMaybe fallback (head items)

main :: Effect Unit
main = do
  logShow (firstOrDefault [ 10, 20 ] 0)
  log (firstOrDefault [] "none")
