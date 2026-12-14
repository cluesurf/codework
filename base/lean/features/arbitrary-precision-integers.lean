def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def twoPow100 : Nat := 2 ^ 100
def fact30 : Nat := factorial 30

theorem exactBigInts :
    twoPow100 = 1267650600228229401496703205376 ∧
    fact30 = 265252859812191058636308480000000 :=
  ⟨rfl, rfl⟩
