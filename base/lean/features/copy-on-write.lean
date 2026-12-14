-- Lean arrays are reference-counted copy-on-write: binding `copy := original` shares the buffer
-- in O(1), and `set!` clones lazily on write so `original` stays intact.
def cowDemo : Array Nat × Array Nat :=
  let original : Array Nat := #[10, 20, 30]
  let copy := original
  let updated := copy.set! 0 99
  (original, updated)

def result : Array Nat × Array Nat :=
  cowDemo
