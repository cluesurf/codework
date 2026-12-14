MACHINE Reachability
SETS Node = { A, B, C, D }
CONSTANTS next, fromA
PROPERTIES
  next = { A |-> B, B |-> C, C |-> D } &
  fromA = closure1(next)[{ A }]
ASSERTIONS
  fromA = { B, C, D } &
  !n.(n : Node => (n |-> n) /: closure1(next))
END
