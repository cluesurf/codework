inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons : α → Vec α n → Vec α (n + 1)

-- The index `k + 1` rules out `Vec.nil` statically, so this match is exhaustive.
def safeHead : Vec α (k + 1) → α
  | .cons head _ => head

def sample : Vec Nat 1 := .cons 10 .nil
def firstItem : Nat := safeHead sample
-- `safeHead (Vec.nil : Vec Nat 0)` fails at compile time because `0` cannot unify with `k + 1`.
