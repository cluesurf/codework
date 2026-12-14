module DependentPatternMatching

%default total

data Vec : Nat -> Type -> Type where
  Nil : Vec 0 a
  Cons : a -> Vec n a -> Vec (S n) a

safeHead : Vec (S k) a -> a
safeHead (Cons x _) = x

firstValue : Int
firstValue = safeHead (Cons 10 Nil)

-- safeHead Nil is rejected at compile time because index 0 cannot unify with S k.
