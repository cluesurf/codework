module OperatorOverloading (Vec2 (..), sumVec) where

data Vec2 = Vec2 Int Int deriving (Eq, Show)

instance Num Vec2 where
  Vec2 x1 y1 + Vec2 x2 y2 = Vec2 (x1 + x2) (y1 + y2)
  Vec2 x1 y1 * Vec2 x2 y2 = Vec2 (x1 * x2) (y1 * y2)
  abs (Vec2 x y) = Vec2 (abs x) (abs y)
  signum (Vec2 x y) = Vec2 (signum x) (signum y)
  fromInteger n = Vec2 (fromInteger n) (fromInteger n)
  negate (Vec2 x y) = Vec2 (negate x) (negate y)

sumVec :: Vec2
sumVec = Vec2 1 2 + Vec2 3 4
