MACHINE GraphCheck
SETS Node
PROPERTIES card(Node) <= 4
VARIABLES next
INVARIANT
  next : Node <-> Node &
  !n.(n : Node => (n |-> n) /: closure1(next))
INITIALISATION next := {}
OPERATIONS
  addEdge(u, v) =
  PRE u : Node & v : Node
  THEN next := next \/ { u |-> v } END
END
