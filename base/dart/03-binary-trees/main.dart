final class TreeNode {
  final TreeNode? left;
  final TreeNode? right;

  TreeNode([this.left, this.right]);

  int check() {
    final l = left;
    final r = right;
    if (l == null || r == null) return 1;
    return 1 + l.check() + r.check();
  }
}

TreeNode makeTree(int depth) {
  if (depth <= 0) return TreeNode();
  return TreeNode(makeTree(depth - 1), makeTree(depth - 1));
}

void main(List<String> args) {
  const minDepth = 4;
  final requested = args.isNotEmpty ? int.parse(args[0]) : 14;
  final maxDepth = requested < minDepth + 2 ? minDepth + 2 : requested;
  final stretchDepth = maxDepth + 1;

  final sb = StringBuffer();
  sb.writeln('stretch tree of depth $stretchDepth\t check: ${makeTree(stretchDepth).check()}');

  final longLivedTree = makeTree(maxDepth);

  for (var depth = minDepth; depth <= maxDepth; depth += 2) {
    final iterations = 1 << (maxDepth - depth + minDepth);
    var total = 0;
    for (var i = 0; i < iterations; i++) {
      total += makeTree(depth).check();
    }
    sb.writeln('$iterations\t trees of depth $depth\t check: $total');
  }

  sb.write('long lived tree of depth $maxDepth\t check: ${longLivedTree.check()}');
  print(sb.toString());
}
