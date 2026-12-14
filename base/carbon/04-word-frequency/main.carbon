import Core library "io";
import Cpp inline """
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
std::string GetArg(int i) { return g_args[i]; }

int RunWordFrequency(const std::string& file_path, int64_t top_n) {
  std::ifstream input(file_path, std::ios::binary);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", file_path.c_str());
    return 1;
  }

  std::vector<unsigned char> bytes(
      (std::istreambuf_iterator<char>(input)),
      std::istreambuf_iterator<char>());

  std::unordered_map<std::string, uint64_t> counts;
  uint64_t total = 0;
  std::string current;
  current.reserve(64);

  auto flush_word = [&]() {
    if (current.empty()) return;
    ++counts[current];
    ++total;
    current.clear();
  };

  for (unsigned char ch : bytes) {
    if ((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z')) {
      if (ch >= 'A' && ch <= 'Z') ch = static_cast<unsigned char>(ch + 32);
      current.push_back(static_cast<char>(ch));
    } else {
      flush_word();
    }
  }
  flush_word();

  std::vector<std::pair<std::string, uint64_t>> entries(counts.begin(), counts.end());
  std::sort(entries.begin(), entries.end(), [](const auto& a, const auto& b) {
    if (a.second != b.second) return a.second > b.second;
    return a.first < b.first;
  });

  size_t limit = static_cast<size_t>(top_n < 0 ? 0 : top_n);
  if (limit > entries.size()) limit = entries.size();
  for (size_t i = 0; i < limit; ++i) {
    std::printf("%s %llu\n", entries[i].first.c_str(), static_cast<unsigned long long>(entries[i].second));
  }
  std::printf("total %llu unique %zu\n", static_cast<unsigned long long>(total), counts.size());
  return 0;
}
""";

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
  return Cpp.RunWordFrequency(file_path, top_n);
}
