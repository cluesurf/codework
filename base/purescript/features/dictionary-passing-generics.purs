module DictionaryPassingGenerics (class Showable, showValue, renderTwice, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

class Showable a where
  showValue :: a -> String

instance Showable Int where
  showValue = show

instance Showable Boolean where
  showValue = show

-- Compiles to one JS function receiving the Showable dictionary at runtime.
renderTwice :: forall a. Showable a => a -> String
renderTwice item = showValue item <> ", " <> showValue item

main :: Effect Unit
main = do
  log (renderTwice 7)
  log (renderTwice true)
