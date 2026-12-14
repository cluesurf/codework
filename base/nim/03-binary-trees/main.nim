import std/[os, strutils]

type
  Node = ref object
    left: Node
    right: Node

proc makeTree(depth: int): Node =
  if depth == 0:
    Node(left: nil, right: nil)
  else:
    Node(left: makeTree(depth - 1), right: makeTree(depth - 1))

proc checkTree(node: Node): int =
  if node.left.isNil or node.right.isNil:
    1
  else:
    1 + checkTree(node.left) + checkTree(node.right)

proc main() =
  let requested = if paramCount() >= 1: parseInt(paramStr(1)) else: 14
  const minDepth = 4
  let effectiveMax = max(minDepth + 2, requested)
  let stretchDepth = effectiveMax + 1

  echo "stretch tree of depth " & $stretchDepth & "\t check: " & $checkTree(makeTree(stretchDepth))

  let longLived = makeTree(effectiveMax)

  var depth = minDepth
  while depth <= effectiveMax:
    let iterations = 1 shl (effectiveMax - depth + minDepth)
    var total = 0
    for _ in 0 ..< iterations:
      total += checkTree(makeTree(depth))
    echo $iterations & "\t trees of depth " & $depth & "\t check: " & $total
    depth += 2

  echo "long lived tree of depth " & $effectiveMax & "\t check: " & $checkTree(longLived)

main()
