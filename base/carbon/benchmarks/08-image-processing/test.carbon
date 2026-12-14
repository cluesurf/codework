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

int RunImagePipelineCli(const std::string& input_path, const std::string& output_path, size_t out_w, size_t out_h, size_t workers) {
  std::ifstream input(input_path, std::ios::binary);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", input_path.c_str());
    return 1;
  }
  std::vector<unsigned char> raw(
      (std::istreambuf_iterator<char>(input)),
      std::istreambuf_iterator<char>());

  auto res = ProcessImageBytes(raw, out_w, out_h, workers);
  if (!res.ok) {
    std::fprintf(stderr, "%s\n", res.error.c_str());
    return 1;
  }

  std::ofstream output(output_path, std::ios::binary);
  if (!output) {
    std::fprintf(stderr, "Failed to write %s\n", output_path.c_str());
    return 1;
  }
  std::string pgm_header = "P5\n" + std::to_string(res.width) + " " + std::to_string(res.height) + "\n255\n";
  output.write(pgm_header.data(), static_cast<std::streamsize>(pgm_header.size()));
  output.write(reinterpret_cast<const char*>(res.pixels.data()), static_cast<std::streamsize>(res.pixels.size()));
  output.close();

  std::printf("dimensions %zux%zu min %d max %d mean %.4f sum %llu\n",
              res.width, res.height, res.min_byte, res.max_byte, res.mean, static_cast<unsigned long long>(res.sum));
  return 0;
}
""";
import library "code";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 5) {
    Core.Print("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
    return 1;
  }
  var out_w: i64 = Cpp.std.strtoll(Cpp.GetArg(3).c_str(), 0 as Cpp.char**, 10);
  var out_h: i64 = Cpp.std.strtoll(Cpp.GetArg(4).c_str(), 0 as Cpp.char**, 10);
  var workers: i64 = 1;
  if (Cpp.ArgCount() > 5) {
    workers = Cpp.std.strtoll(Cpp.GetArg(5).c_str(), 0 as Cpp.char**, 10);
    if (workers < 1) {
      workers = 1;
    }
  }
  return Cpp.RunImagePipelineCli(
      Cpp.GetArg(1),
      Cpp.GetArg(2),
      out_w as Cpp.size_t,
      out_h as Cpp.size_t,
      workers as Cpp.size_t);
}
