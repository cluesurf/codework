export interface TreeNode {
  left: TreeNode | null
  right: TreeNode | null
}

export function makeTree(depth: number): TreeNode {
  if (depth === 0) return { left: null, right: null }
  return { left: makeTree(depth - 1), right: makeTree(depth - 1) }
}

export function checkTree(node: TreeNode): number {
  if (node.left === null || node.right === null) return 1
  return 1 + checkTree(node.left) + checkTree(node.right)
}

export function runBinaryTrees(requested: number): string[] {
  const minDepth = 4
  const maxDepth = requested < minDepth + 2 ? minDepth + 2 : requested
  const stretchDepth = maxDepth + 1
  const lines: string[] = []

  lines.push(`stretch tree of depth ${stretchDepth}\t check: ${checkTree(makeTree(stretchDepth))}`)

  const longLivedTree = makeTree(maxDepth)

  for (let depth = minDepth; depth <= maxDepth; depth += 2) {
    const iterations = 1 << (maxDepth - depth + minDepth)
    let total = 0
    for (let i = 0; i < iterations; i++) {
      total += checkTree(makeTree(depth))
    }
    lines.push(`${iterations}\t trees of depth ${depth}\t check: ${total}`)
  }

  lines.push(`long lived tree of depth ${maxDepth}\t check: ${checkTree(longLivedTree)}`)
  return lines
}
