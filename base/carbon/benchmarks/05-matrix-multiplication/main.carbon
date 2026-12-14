import Core library "io";
import Cpp inline """
#include <cstddef>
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

struct MatrixInputs {
  int64_t n = 0;
  std::vector<double> a;
  std::vector<double> b;
  bool ok = false;
};

MatrixInputs LoadMatrices(const std::string& path) {
  MatrixInputs out;
  std::ifstream input(path);
  if (!input) return out;
  if (!(input >> out.n) || out.n < 1) return out;
  size_t count = static_cast<size_t>(out.n) * static_cast<size_t>(out.n);
  out.a.resize(count);
  out.b.resize(count);
  for (size_t i = 0; i < count; ++i) input >> out.a[i];
  for (size_t i = 0; i < count; ++i) input >> out.b[i];
  out.ok = true;
  return out;
}

void PrintMatrixResult(int64_t n, double trace, double sum, double c00, double cmid, double cend) {
  std::printf("size %lld\n", static_cast<long long>(n));
  std::printf("trace %.6f\n", trace);
  std::printf("sum %.6f\n", sum);
  std::printf("corners %.6f %.6f %.6f\n", c00, cmid, cend);
}
""";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 2) {
    Core.Print("Usage: program <input_file>");
    return 1;
  }

  var inputs: Cpp.MatrixInputs = Cpp.LoadMatrices(Cpp.GetArg(1));
  if (not inputs.ok) {
    Core.Print("Failed to load matrix file");
    return 1;
  }

  var n: i64 = inputs.n;
  var count: i64 = n * n;
  var c: Cpp.std.vector(f64) = Cpp.std.vector(f64)(count, 0.0);

  var i: i64 = 0;
  while (i < n) {
    var i_row: i64 = i * n;
    var k: i64 = 0;
    while (k < n) {
      var aik: f64 = inputs.a[i_row + k];
      var k_row: i64 = k * n;
      var j: i64 = 0;
      while (j < n) {
        c[i_row + j] += aik * inputs.b[k_row + j];
        j += 1;
      }
      k += 1;
    }
    i += 1;
  }

  var trace: f64 = 0.0;
  i = 0;
  while (i < n) {
    trace += c[i * n + i];
    i += 1;
  }

  var sum: f64 = 0.0;
  i = 0;
  while (i < count) {
    sum += c[i];
    i += 1;
  }

  var mid: i64 = n / 2;
  Cpp.PrintMatrixResult(n, trace, sum, c[0], c[mid * n + mid], c[count - 1]);
  return 0;
}
