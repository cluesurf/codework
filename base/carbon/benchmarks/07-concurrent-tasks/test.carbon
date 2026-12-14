import Core library "io";
import Cpp inline """
#include <cctype>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
std::string GetArg(int i) { return g_args[i]; }

int RunConcurrentTasksCli(const std::string& base_url, const std::string& jobs_path, size_t concurrency) {
  std::ifstream input(jobs_path);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", jobs_path.c_str());
    return 1;
  }

  std::vector<Job> jobs;
  std::string line;
  while (std::getline(input, line)) {
    size_t pos = 0;
    while (pos < line.size() && std::isspace(static_cast<unsigned char>(line[pos]))) ++pos;
    if (pos == line.size() || line[pos] == '#') continue;
    std::istringstream iss(line.substr(pos));
    std::string id;
    int64_t timeout_ms = 0;
    if (iss >> id >> timeout_ms) {
      jobs.push_back(Job{std::move(id), timeout_ms});
    }
  }

  auto out = ExecuteJobBatch(base_url, jobs, concurrency);
  if (!out.resolved) {
    std::fprintf(stderr, "Failed to resolve %s:%s\n", out.host.c_str(), out.port.c_str());
    return 1;
  }

  for (const auto& item : out.results) {
    if (item.kind == OutcomeKind::Ok) {
      std::printf("%s ok %lld\n", item.id.c_str(), static_cast<long long>(item.detail));
    } else if (item.kind == OutcomeKind::HttpError) {
      std::printf("%s http_error %lld\n", item.id.c_str(), static_cast<long long>(item.detail));
    } else {
      std::printf("%s timeout\n", item.id.c_str());
    }
  }
  std::printf("completed %zu failed %zu checksum %lld\n",
              out.completed, out.failed, static_cast<long long>(out.checksum));
  return 0;
}
""";
import library "code";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 3) {
    Core.Print("Usage: program <base_url> <jobs_file> <concurrency>");
    return 1;
  }
  var concurrency: i64 = 4;
  if (Cpp.ArgCount() > 3) {
    concurrency = Cpp.std.strtoll(Cpp.GetArg(3).c_str(), 0 as Cpp.char**, 10);
    if (concurrency < 1) {
      concurrency = 1;
    }
  }
  return Cpp.RunConcurrentTasksCli(Cpp.GetArg(1), Cpp.GetArg(2), concurrency as Cpp.size_t);
}
