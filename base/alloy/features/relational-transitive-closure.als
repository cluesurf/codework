abstract sig Node {
  next: set Node
}
one sig A, B, C, D extends Node {}

fact chain {
  next = A -> B + B -> C + C -> D
}

assert reachabilityAndAcyclic {
  A.^next = B + C + D
  no n: Node | n in n.^next
}

check reachabilityAndAcyclic for 4
