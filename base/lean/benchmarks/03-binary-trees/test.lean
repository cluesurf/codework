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

def main (args : List String) : IO Unit := do
  let maxDepth := match args.head? with
    | some s => s.toNat?.getD 14
    | none => 14
  let minDepth := 4
  let effectiveMax := if maxDepth < minDepth + 2 then minDepth + 2 else maxDepth
  let stretchDepth := effectiveMax + 1

  let stretchCheck := checkTree (makeTree stretchDepth)
  IO.println s!"stretch tree of depth {stretchDepth}\t check: {stretchCheck}"

  let longLived := makeTree effectiveMax

  let mut depth := minDepth
  while depth <= effectiveMax do
    let iterations := 1 <<< (effectiveMax - depth + minDepth)
    let totalCheck := checkTreesAtDepth depth iterations
    IO.println s!"{iterations}\t trees of depth {depth}\t check: {totalCheck}"
    depth := depth + 2

  IO.println s!"long lived tree of depth {effectiveMax}\t check: {checkTree longLived}"
