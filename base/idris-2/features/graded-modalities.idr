module GradedModalities

data Pair1 : Type -> Type -> Type where
  MkPair1 : (1 x : a) -> (1 y : b) -> Pair1 a b

data Graded : Nat -> Type -> Type where
  MkGraded : (value : a) -> Graded n a

split : {m, n : Nat} -> (1 g : Graded (m + n) a) -> Pair1 (Graded m a) (Graded n a)
split (MkGraded value) = MkPair1 (MkGraded value) (MkGraded value)

extract : (1 g : Graded 1 a) -> a
extract (MkGraded value) = value

duplicatePair : (1 x : Graded 2 Int) -> (Int, Int)
duplicatePair x =
  case split {m = 1} {n = 1} x of
    MkPair1 first second => (extract first, extract second)

pairSeven : (Int, Int)
pairSeven = duplicatePair (MkGraded 7)
