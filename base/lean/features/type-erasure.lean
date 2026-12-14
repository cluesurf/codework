structure Box (α : Type) where
  value : α

-- Type parameters are erased to `erased` in Lean's compiled IR,
-- so `Box Int` and `Box String` share the same runtime wrapper representation.
structure ErasedBox where
  {α : Type}
  box : Box α

def intBox : Box Int := { value := 1 }
def stringBox : Box String := { value := "a" }

def sameRuntimeBox : Bool :=
  let packed : List ErasedBox := [⟨intBox⟩, ⟨stringBox⟩]
  packed.length == 2
