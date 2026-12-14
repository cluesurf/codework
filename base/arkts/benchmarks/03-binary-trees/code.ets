export class TreeNode {
  left: TreeNode | null;
  right: TreeNode | null;

  constructor(left: TreeNode | null, right: TreeNode | null) {
    this.left = left;
    this.right = right;
  }
}

export function makeTree(depth: int): TreeNode {
  if (depth <= 0) {
    return new TreeNode(null, null);
  }
  return new TreeNode(makeTree(depth - 1), makeTree(depth - 1));
}

export function checkTree(node: TreeNode): int {
  if (node.left !== null && node.right !== null) {
    return 1 + checkTree(node.left!) + checkTree(node.right!);
  }
  return 1;
}

export function runBinaryTrees(requestedMaxDepth: int): Array<string> {
  const minimumDepth: int = 4;
  const effectiveMax: int = requestedMaxDepth < minimumDepth + 2 ? minimumDepth + 2 : requestedMaxDepth;
  const stretchDepth: int = effectiveMax + 1;
  const lines: Array<string> = new Array<string>();

  const stretchCheck: int = checkTree(makeTree(stretchDepth));
  lines.push(`stretch tree of depth ${stretchDepth}\t check: ${stretchCheck}`);

  const longLived: TreeNode = makeTree(effectiveMax);

  for (let depth: int = minimumDepth; depth <= effectiveMax; depth += 2) {
    const iterations: int = 1 << (effectiveMax - depth + minimumDepth);
    let total: int = 0;
    for (let iteration: int = 0; iteration < iterations; iteration++) {
      total += checkTree(makeTree(depth));
    }
    lines.push(`${iterations}\t trees of depth ${depth}\t check: ${total}`);
  }

  const longCheck: int = checkTree(longLived);
  lines.push(`long lived tree of depth ${effectiveMax}\t check: ${longCheck}`);
  return lines;
}
