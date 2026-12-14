module TypeClasses (class Printable, render, formatPair, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

class Printable a where
  render :: a -> String

instance Printable Int where
  render = show

instance Printable Boolean where
  render = show

formatPair :: forall a b. Printable a => Printable b => a -> b -> String
formatPair left right = render left <> ", " <> render right

main :: Effect Unit
main = log (formatPair 7 true)
