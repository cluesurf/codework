def Stream (A : Type) : Type := codata [
| x .head : A
| x .tail : Stream A
]

def ones : Stream Nat := [
| .head => suc. zero.
| .tail => ones
]

-- Unguarded corecursion is rejected by productivity checking:
-- def bad : Stream Nat := bad .tail
