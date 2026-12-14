module ConditionalConformance (Box(..), Opaque(..), main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

data Box a = Box a

instance Eq a => Eq (Box a) where
  eq (Box left) (Box right) = left == right

data Opaque = Opaque

-- Box Opaque == Box Opaque fails at compile time because Opaque lacks Eq.
main :: Effect Unit
main = do
  logShow (Box 5 == Box 5)
  logShow (Box 5 == Box 6)
