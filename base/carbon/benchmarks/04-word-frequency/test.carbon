import Core library "io";
import Cpp inline """
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
std::string GetArg(int i) { return g_args[i]; }

int RunWordFrequencyFile(const std::string& file_path, int64_t top_n) {
  std::ifstream input(file_path, std::ios::binary);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", file_path.c_str());
    return 1;
  }

  std::vector<unsigned char> bytes(
      (std::istreambuf_iterator<char>(input)),
      std::istreambuf_iterator<char>());

  auto result = CountWords(bytes, top_n);
  for (const auto& entry : result.top) {
    std::printf("%s %llu\n", entry.first.c_str(), static_cast<unsigned long long>(entry.second));
  }
  std::printf("total %llu unique %zu\n", static_cast<unsigned long long>(result.total), result.unique);
  return 0;
}
""";
import library "code";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 2) {
    Core.Print("Usage: program <input_file> [top_n]");
    return 1;
  }
  var file_path: Cpp.std.string = Cpp.GetArg(1);
  var top_n: i64 = 10;
  if (Cpp.ArgCount() > 2) {
    top_n = Cpp.std.strtoll(Cpp.GetArg(2).c_str(), 0 as Cpp.char**, 10);
    if (top_n < 0) {
      top_n = 0;
    }
  }
  return Cpp.RunWordFrequencyFile(file_path, top_n);
}
