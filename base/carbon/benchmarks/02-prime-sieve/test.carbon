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
int64_t ArgAsI64(int i, int64_t fallback) {
  if (i >= static_cast<int>(g_args.size())) return fallback;
  return std::strtoll(g_args[i].c_str(), nullptr, 10);
}
void PrintSieveResult(int64_t count, int64_t last_prime, int64_t sum) {
  std::printf("%lld %lld %lld\n",
              static_cast<long long>(count),
              static_cast<long long>(last_prime),
              static_cast<long long>(sum));
}
""";
import library "code";

fn Run() -> i32 {
  var limit: i64 = Cpp.ArgAsI64(1, 1000000);
  var result: SieveResult = PrimeSieve(limit);
  Cpp.PrintSieveResult(result.count, result.last_prime, result.sum);
  return 0;
}
