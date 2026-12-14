library "code";
import Cpp inline """
#include <cstdint>
#include <memory>

struct TreeNode {
  std::unique_ptr<TreeNode> left;
  std::unique_ptr<TreeNode> right;
};

TreeNode* MakeTreeRaw(int depth) {
  auto node = new TreeNode();
  if (depth > 0) {
    node->left.reset(MakeTreeRaw(depth - 1));
    node->right.reset(MakeTreeRaw(depth - 1));
  }
  return node;
}

int64_t CheckTreeRaw(const TreeNode* node) {
  if (!node->left || !node->right) return 1;
  return 1 + CheckTreeRaw(node->left.get()) + CheckTreeRaw(node->right.get());
}

void FreeTreeRaw(TreeNode* node) {
  delete node;
}
""";

fn EffectiveMaxDepth(requested: i32) -> i32 {
  let min_depth: i32 = 4;
  if (requested < min_depth + 2) {
    return min_depth + 2;
  }
  return requested;
}

fn CheckSingleTree(depth: i32) -> i64 {
  var tree: Cpp.TreeNode* = Cpp.MakeTreeRaw(depth);
  var check: i64 = Cpp.CheckTreeRaw(tree);
  Cpp.FreeTreeRaw(tree);
  return check;
}

fn CheckDepthBatch(depth: i32, iterations: i64) -> i64 {
  var total: i64 = 0;
  var iter: i64 = 0;
  while (iter < iterations) {
    total += CheckSingleTree(depth);
    iter += 1;
  }
  return total;
}

fn Pow2(shift: i32) -> i64 {
  var value: i64 = 1;
  var s: i32 = 0;
  while (s < shift) {
    value *= 2;
    s += 1;
  }
  return value;
}
