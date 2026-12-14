-- Compound `+=` macro in `do` blocks evaluates the target index expression once.
syntax ident "[" term "]" " += " term : doElem
macro_rules
  | `(doElem| $target:ident [ $idx:term ] += $delta:term) =>
    `(doElem| do
      let slotIndex ← id $idx
      $target:ident := ($target:ident).modify slotIndex (· + $delta))

def bumpSlot (counts : Array Nat) (getIndex : StateM Nat Nat) : Array Nat × Nat :=
  let action : StateM Nat (Array Nat) := do
    let mut updated := counts
    updated[getIndex] += 5
    return updated
  action.run 0

def demo : Array Nat × Nat :=
  bumpSlot #[10, 20] (modify (· + 1) *> pure 1)
