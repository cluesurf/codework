structure Vec2 where
  x : Int
  y : Int
  deriving Repr

instance : Add Vec2 where
  add a b := { x := a.x + b.x, y := a.y + b.y }

def sumVec : Vec2 :=
  Vec2.mk 1 2 + Vec2.mk 3 4
