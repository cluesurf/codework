module InstanceSearchPriorities (class Format, formatValue, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

class Format a where
  formatValue :: a -> String

-- PureScript instance chains try branches strictly from top to bottom.
instance Format Int where
  formatValue _ = "int"
else instance Format a where
  formatValue _ = "generic"

main :: Effect Unit
main = do
  log (formatValue 42)
  log (formatValue true)
