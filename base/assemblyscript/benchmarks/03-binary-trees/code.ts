export class TreeNode {
  left: TreeNode | null;
  right: TreeNode | null;

  constructor(left: TreeNode | null, right: TreeNode | null) {
    this.left = left;
    this.right = right;
  }
}

export function makeTree(depth: i32): TreeNode {
  if (depth <= 0) {
    return new TreeNode(null, null);
  }
  return new TreeNode(makeTree(depth - 1), makeTree(depth - 1));
}

export function checkTree(node: TreeNode): i32 {
  const left = node.left;
  const right = node.right;
  if (left !== null && right !== null) {
    return 1 + checkTree(left) + checkTree(right);
  }
  return 1;
}

export function runBinaryTrees(requestedMaxDepth: i32): Array<string> {
  const minimumDepth: i32 = 4;
  const effectiveMax: i32 = requestedMaxDepth < minimumDepth + 2 ? minimumDepth + 2 : requestedMaxDepth;
  const stretchDepth: i32 = effectiveMax + 1;
  const lines = new Array<string>();

  const stretchCheck = checkTree(makeTree(stretchDepth));
  lines.push(`stretch tree of depth ${stretchDepth}\t check: ${stretchCheck}`);

  const longLived = makeTree(effectiveMax);

  for (let depth: i32 = minimumDepth; depth <= effectiveMax; depth += 2) {
    const iterations: i32 = 1 << (effectiveMax - depth + minimumDepth);
    let total: i32 = 0;
    for (let iteration: i32 = 0; iteration < iterations; iteration++) {
      total += checkTree(makeTree(depth));
    }
    lines.push(`${iterations}\t trees of depth ${depth}\t check: ${total}`);
  }

  const longCheck = checkTree(longLived);
  lines.push(`long lived tree of depth ${effectiveMax}\t check: ${longCheck}`);
  return lines;
}
