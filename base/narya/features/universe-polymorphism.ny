def id (A : Type) (x : A) : A := x

-- Applied at value level (Nat) and type level (Type)
def numId : Nat := id Nat 42
def typeId : Type := id Type Nat
