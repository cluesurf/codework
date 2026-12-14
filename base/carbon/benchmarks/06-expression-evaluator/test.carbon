import Core library "io";
import Cpp inline """
#include <cctype>
#include <cstdio>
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

static std::string Trim(const std::string& s) {
  size_t a = 0;
  while (a < s.size() && std::isspace(static_cast<unsigned char>(s[a]))) ++a;
  size_t b = s.size();
  while (b > a && std::isspace(static_cast<unsigned char>(s[b - 1]))) --b;
  return s.substr(a, b - a);
}

int RunEvaluatorFile(const std::string& path) {
  std::ifstream input(path);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", path.c_str());
    return 1;
  }
  std::string raw;
  while (std::getline(input, raw)) {
    std::string line = Trim(raw);
    if (line.empty() || line[0] == '#') continue;
    auto res = EvaluateLine(line);
    if (res.ok) {
      std::printf("ok %.6f\n", res.value);
    } else {
      std::printf("error %s\n", res.error_tag.c_str());
    }
  }
  return 0;
}
""";
import library "code";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 2) {
    Core.Print("Usage: program <input_file>");
    return 1;
  }
  return Cpp.RunEvaluatorFile(Cpp.GetArg(1));
}
