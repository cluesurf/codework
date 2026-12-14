re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Recursive complete binary tree construction and checksum traversal.

unit @binary_trees

type @TreeNode = union {
  leaf,
  branch { left: @TreeNode, right: @TreeNode }
}

fn @make_tree(%depth: int) -> @TreeNode {
  if %depth <= 0 {
    return @TreeNode.leaf
  }
  %left = @make_tree(%depth - 1)
  %right = @make_tree(%depth - 1)
  return @TreeNode.branch { left: %left, right: %right }
}

fn @check_tree(%node: @TreeNode) -> int {
  return match %node {
    leaf => 1
    branch(%fields) => 1 + @check_tree(%fields.left) + @check_tree(%fields.right)
  }
}
