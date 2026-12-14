module WildcardPatterns (middle, main) where

import Prelude

import Data.Tuple.Nested (type (/\), (/\))
import Effect (Effect)
import Effect.Console (log, logShow)

middle :: forall a b c. (a /\ b /\ c) -> b
middle (_ /\ y /\ _) = y

main :: Effect Unit
main = do
  logShow (middle (1 /\ 42 /\ 9))
  log (middle ("a" /\ "b" /\ "c"))
