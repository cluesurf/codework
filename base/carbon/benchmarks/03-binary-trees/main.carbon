import Core library "io";
import Cpp inline """
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <string>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgAsI32(int i, int fallback) {
  if (i >= static_cast<int>(g_args.size())) return fallback;
  return std::atoi(g_args[i].c_str());
}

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

void PrintStretch(int depth, int64_t check) {
  std::printf("stretch tree of depth %d\t check: %lld\n", depth, static_cast<long long>(check));
}

void PrintDepth(int64_t iterations, int depth, int64_t total) {
  std::printf("%lld\t trees of depth %d\t check: %lld\n",
              static_cast<long long>(iterations), depth, static_cast<long long>(total));
}

void PrintLongLived(int depth, int64_t check) {
  std::printf("long lived tree of depth %d\t check: %lld\n", depth, static_cast<long long>(check));
}
""";

fn Run() -> i32 {
  let min_depth: i32 = 4;
  var requested: i32 = Cpp.ArgAsI32(1, 14);
  var effective_max: i32 = requested;
  if (effective_max < min_depth + 2) {
    effective_max = min_depth + 2;
  }
  var stretch_depth: i32 = effective_max + 1;

  var stretch: Cpp.TreeNode* = Cpp.MakeTreeRaw(stretch_depth);
  Cpp.PrintStretch(stretch_depth, Cpp.CheckTreeRaw(stretch));
  Cpp.FreeTreeRaw(stretch);

  var long_lived: Cpp.TreeNode* = Cpp.MakeTreeRaw(effective_max);

  var depth: i32 = min_depth;
  while (depth <= effective_max) {
    var shift: i32 = effective_max - depth + min_depth;
    var iterations: i64 = 1;
    var s: i32 = 0;
    while (s < shift) {
      iterations *= 2;
      s += 1;
    }

    var total: i64 = 0;
    var iter: i64 = 0;
    while (iter < iterations) {
      var tree: Cpp.TreeNode* = Cpp.MakeTreeRaw(depth);
      total += Cpp.CheckTreeRaw(tree);
      Cpp.FreeTreeRaw(tree);
      iter += 1;
    }

    Cpp.PrintDepth(iterations, depth, total);
    depth += 2;
  }

  Cpp.PrintLongLived(effective_max, Cpp.CheckTreeRaw(long_lived));
  Cpp.FreeTreeRaw(long_lived);
  return 0;
}
