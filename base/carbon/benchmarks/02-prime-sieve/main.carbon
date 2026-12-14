import Core library "io";
import Cpp library "<cstdint>";
import Cpp library "<cstdlib>";
import Cpp library "<vector>";

import Cpp inline """
#include <cstdint>
#include <cstdlib>
#include <string>
#include <vector>
static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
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

fn Run() -> i32 {
  var limit: i64 = Cpp.ArgAsI64(1, 1000000);
  if (limit < 2) {
    Core.Print("0 0 0");
    return 0;
  }

  var is_prime: Cpp.std.vector(u8) = Cpp.std.vector(u8)(limit + 1, 1);
  is_prime[0] = 0;
  is_prime[1] = 0;

  var p: i64 = 2;
  while (p * p <= limit) {
    if (is_prime[p] != 0) {
      var m: i64 = p * p;
      while (m <= limit) {
        is_prime[m] = 0;
        m += p;
      }
    }
    p += 1;
  }

  var count: i64 = 0;
  var last_prime: i64 = 0;
  var sum: i64 = 0;

  var i: i64 = 2;
  while (i <= limit) {
    if (is_prime[i] != 0) {
      count += 1;
      last_prime = i;
      sum += i;
    }
    i += 1;
  }

  Cpp.PrintSieveResult(count, last_prime, sum);
  return 0;
}
