module OperatorOverloading (Vec2 (..)) where

data Vec2 = Vec2 Int Int
  deriving (Eq, Show)

instance Num Vec2 where
  Vec2 x1 y1 + Vec2 x2 y2 = Vec2 (x1 + x2) (y1 + y2)
  Vec2 x1 y1 - Vec2 x2 y2 = Vec2 (x1 - x2) (y1 - y2)
  Vec2 x1 y1 * Vec2 x2 y2 = Vec2 (x1 * x2) (y1 * y2)
  abs (Vec2 x y)          = Vec2 (abs x) (abs y)
  signum (Vec2 x y)       = Vec2 (signum x) (signum y)
  fromInteger n           = let v = fromInteger n in Vec2 v v

main :: IO ()
main = print (Vec2 1 2 + Vec2 3 4)
