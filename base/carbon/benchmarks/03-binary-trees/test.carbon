import Core library "io";
import Cpp inline """
#include <cstdint>
#include <cstdio>
#include <cstdlib>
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
import library "code";

fn Run() -> i32 {
  let min_depth: i32 = 4;
  var requested: i32 = Cpp.ArgAsI32(1, 14);
  var effective_max: i32 = EffectiveMaxDepth(requested);
  var stretch_depth: i32 = effective_max + 1;

  Cpp.PrintStretch(stretch_depth, CheckSingleTree(stretch_depth));

  var long_lived: Cpp.TreeNode* = Cpp.MakeTreeRaw(effective_max);

  var depth: i32 = min_depth;
  while (depth <= effective_max) {
    var iterations: i64 = Pow2(effective_max - depth + min_depth);
    var total: i64 = CheckDepthBatch(depth, iterations);
    Cpp.PrintDepth(iterations, depth, total);
    depth += 2;
  }

  Cpp.PrintLongLived(effective_max, Cpp.CheckTreeRaw(long_lived));
  Cpp.FreeTreeRaw(long_lived);
  return 0;
}
