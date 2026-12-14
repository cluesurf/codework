class MyFunctor (F : Type → Type) where
  fmap : (α → β) → F α → F β

instance : MyFunctor Option where
  fmap fn
    | some x => some (fn x)
    | none => none

def incremented : Option Nat :=
  MyFunctor.fmap (· + 1) (some 4)
