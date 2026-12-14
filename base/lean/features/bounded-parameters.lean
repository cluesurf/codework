def largest [Ord α] (first second : α) : α :=
  match compare first second with
  | .lt => second
  | _ => first

structure Token where
  code : Nat

def maxNumber : Int := largest (7 : Int) 12
def maxWord : String := largest "apple" "pear"
-- `largest (Token.mk 1) (Token.mk 2)` fails at compile time: no `Ord Token` instance.
