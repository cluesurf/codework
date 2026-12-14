section stats :=
  def min (a b : Nat) : Nat := match leNat a b [ | true. => a | false. => b ]
  def max (a b : Nat) : Nat := match leNat a b [ | true. => b | false. => a ]
  def abs (n : Int) : Nat := absInt n
end

import stats | union (only min) (only max)

def lowest : Nat := min 3 7
-- abs remains unbound in this scope
