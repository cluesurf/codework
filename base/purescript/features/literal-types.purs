module LiteralTypes (class Direction, step, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)
import Type.Proxy (Proxy(..))

-- PureScript supports type-level string literals of kind Symbol.
class Direction (dir :: Symbol) where
  step :: Proxy dir -> Tuple Int Int

instance Direction "north" where
  step _ = Tuple 0 1

instance Direction "south" where
  step _ = Tuple 0 (-1)

instance Direction "east" where
  step _ = Tuple 1 0

instance Direction "west" where
  step _ = Tuple (-1) 0

-- step (Proxy :: Proxy "up") fails at compile time with no Direction instance.
main :: Effect Unit
main = logShow (step (Proxy :: Proxy "north"))
