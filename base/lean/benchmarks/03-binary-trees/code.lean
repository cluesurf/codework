inductive Tree where
  | leaf
  | node (left right : Tree)

def makeTree : Nat → Tree
  | 0 => .leaf
  | d + 1 => .node (makeTree d) (makeTree d)

def checkTree : Tree → Nat
  | .leaf => 1
  | .node l r => 1 + checkTree l + checkTree r

def checkTreesAtDepth (depth iterations : Nat) : Nat := Id.run do
  let mut totalCheck := 0
  for _ in [0 : iterations] do
    totalCheck := totalCheck + checkTree (makeTree depth)
  return totalCheck
