module OperatorOverloading

record Vec2 where
  constructor MkVec2
  x : Int
  y : Int

Num Vec2 where
  (MkVec2 x1 y1) + (MkVec2 x2 y2) = MkVec2 (x1 + x2) (y1 + y2)
  (MkVec2 x1 y1) * (MkVec2 x2 y2) = MkVec2 (x1 * x2) (y1 * y2)
  fromInteger n = MkVec2 (fromInteger n) (fromInteger n)

sumVec : Vec2
sumVec = MkVec2 1 2 + MkVec2 3 4
