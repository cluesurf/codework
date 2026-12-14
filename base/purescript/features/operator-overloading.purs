module OperatorOverloading (Vec2(..), summed, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

data Vec2 = Vec2 Int Int

derive instance Eq Vec2

instance Show Vec2 where
  show (Vec2 x y) = "Vec2 " <> show x <> " " <> show y

instance Semiring Vec2 where
  add (Vec2 x1 y1) (Vec2 x2 y2) = Vec2 (x1 + x2) (y1 + y2)
  zero = Vec2 0 0
  mul (Vec2 x1 y1) (Vec2 x2 y2) = Vec2 (x1 * x2) (y1 * y2)
  one = Vec2 1 1

summed :: Vec2
summed = Vec2 1 2 + Vec2 3 4

main :: Effect Unit
main = logShow summed
