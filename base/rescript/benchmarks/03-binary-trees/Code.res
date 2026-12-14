type rec tree =
  | Leaf
  | Node(tree, tree)

let rec makeTree = (depth: int): tree =>
  if depth <= 0 {
    Leaf
  } else {
    Node(makeTree(depth - 1), makeTree(depth - 1))
  }

let rec checkTree = (node: tree): int =>
  switch node {
  | Leaf => 1
  | Node(left, right) => 1 + checkTree(left) + checkTree(right)
  }

let runBinaryTrees = (requestedMaxDepth: int): array<string> => {
  let minimumDepth = 4
  let effectiveMax =
    requestedMaxDepth < minimumDepth + 2 ? minimumDepth + 2 : requestedMaxDepth
  let stretchDepth = effectiveMax + 1
  let lines = []

  let stretchCheck = checkTree(makeTree(stretchDepth))
  lines->Array.push(`stretch tree of depth ${Int.toString(stretchDepth)}\t check: ${Int.toString(stretchCheck)}`)

  let longLivedTree = makeTree(effectiveMax)

  let depth = ref(minimumDepth)
  while depth.contents <= effectiveMax {
    let iterations = Int.Bitwise.shiftLeft(1, effectiveMax - depth.contents + minimumDepth)
    let total = ref(0)
    let iteration = ref(0)
    while iteration.contents < iterations {
      total := total.contents + checkTree(makeTree(depth.contents))
      iteration := iteration.contents + 1
    }
    lines->Array.push(
      `${Int.toString(iterations)}\t trees of depth ${Int.toString(depth.contents)}\t check: ${Int.toString(total.contents)}`,
    )
    depth := depth.contents + 2
  }

  let longLivedCheck = checkTree(longLivedTree)
  lines->Array.push(`long lived tree of depth ${Int.toString(effectiveMax)}\t check: ${Int.toString(longLivedCheck)}`)
  lines
}
