import Core library "io";
import Cpp inline """
#include <algorithm>
#include <atomic>
#include <cctype>
#include <cerrno>
#include <chrono>
#include <csignal>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <netdb.h>
#include <sstream>
#include <string>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/types.h>
#include <thread>
#include <unistd.h>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
std::string GetArg(int i) { return g_args[i]; }

struct Job {
  std::string id;
  int64_t timeout_ms;
};

enum class OutcomeKind { Ok, HttpError, Timeout };

struct JobResult {
  std::string id;
  OutcomeKind kind = OutcomeKind::Timeout;
  int64_t detail = 0;
};

struct Endpoint {
  sockaddr_storage addr{};
  socklen_t addrlen = 0;
  int family = 0;
  int socktype = 0;
  int protocol = 0;
  std::string host_header;
};

static int64_t NowMs() {
  auto now = std::chrono::steady_clock::now().time_since_epoch();
  return std::chrono::duration_cast<std::chrono::milliseconds>(now).count();
}

static bool SetSocketTimeout(int fd, int optname, int64_t ms) {
  if (ms < 1) ms = 1;
  timeval tv{};
  tv.tv_sec = static_cast<time_t>(ms / 1000);
  tv.tv_usec = static_cast<suseconds_t>((ms % 1000) * 1000);
  return setsockopt(fd, SOL_SOCKET, optname, &tv, sizeof(tv)) == 0;
}

static std::string PercentEncode(const std::string& input) {
  static const char hex[] = "0123456789ABCDEF";
  std::string out;
  out.reserve(input.size() * 2);
  for (unsigned char c : input) {
    bool safe = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') ||
                (c >= '0' && c <= '9') || c == '-' || c == '_' || c == '.' || c == '~';
    if (safe) {
      out.push_back(static_cast<char>(c));
    } else {
      out.push_back('%');
      out.push_back(hex[c >> 4]);
      out.push_back(hex[c & 0x0F]);
    }
  }
  return out;
}

static bool HeaderContainsChunked(const std::string& headers) {
  size_t pos = 0;
  while (pos < headers.size()) {
    size_t end = headers.find('\n', pos);
    if (end == std::string::npos) end = headers.size();
    size_t line_end = end;
    if (line_end > pos && headers[line_end - 1] == '\r') --line_end;
    size_t colon = headers.find(':', pos);
    if (colon != std::string::npos && colon < line_end) {
      std::string key = headers.substr(pos, colon - pos);
      for (char& ch : key) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
      if (key == "transfer-encoding") {
        std::string val = headers.substr(colon + 1, line_end - (colon + 1));
        for (char& ch : val) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
        if (val.find("chunked") != std::string::npos) return true;
      }
    }
    pos = end < headers.size() ? end + 1 : headers.size();
  }
  return false;
}

static bool DecodeChunked(const std::string& raw, std::string& out) {
  out.clear();
  size_t pos = 0;
  while (pos < raw.size()) {
    size_t crlf = raw.find("\r\n", pos);
    if (crlf == std::string::npos) return false;
    std::string size_str = raw.substr(pos, crlf - pos);
    size_t semi = size_str.find(';');
    if (semi != std::string::npos) size_str.resize(semi);
    char* endp = nullptr;
    unsigned long long chunk_size = std::strtoull(size_str.c_str(), &endp, 16);
    if (endp == size_str.c_str()) return false;
    pos = crlf + 2;
    if (chunk_size == 0) return true;
    if (pos + chunk_size > raw.size()) return false;
    out.append(raw, pos, static_cast<size_t>(chunk_size));
    pos += static_cast<size_t>(chunk_size);
    if (pos + 2 <= raw.size() && raw[pos] == '\r' && raw[pos + 1] == '\n') {
      pos += 2;
    }
  }
  return true;
}

static JobResult ExecuteJob(const Endpoint& endpoint, const Job& job) {
  JobResult result;
  result.id = job.id;
  result.kind = OutcomeKind::Timeout;

  const int64_t deadline = NowMs() + job.timeout_ms;
  int64_t rem = deadline - NowMs();
  if (rem <= 0) return result;

  int fd = socket(endpoint.family, endpoint.socktype, endpoint.protocol);
  if (fd < 0) return result;

  if (!SetSocketTimeout(fd, SO_SNDTIMEO, rem) || !SetSocketTimeout(fd, SO_RCVTIMEO, rem)) {
    close(fd);
    return result;
  }

  if (connect(fd, reinterpret_cast<const sockaddr*>(&endpoint.addr), endpoint.addrlen) != 0) {
    close(fd);
    return result;
  }

  std::string request = "GET /job/" + PercentEncode(job.id) +
                        " HTTP/1.1\r\nHost: " + endpoint.host_header +
                        "\r\nConnection: close\r\n\r\n";

  size_t sent = 0;
  while (sent < request.size()) {
    rem = deadline - NowMs();
    if (rem <= 0 || !SetSocketTimeout(fd, SO_SNDTIMEO, rem)) {
      close(fd);
      return result;
    }
    ssize_t n = send(fd, request.data() + sent, request.size() - sent, 0);
    if (n < 0) {
      if (errno == EINTR) continue;
      close(fd);
      return result;
    }
    sent += static_cast<size_t>(n);
  }

  std::string response;
  response.reserve(1024);
  char buffer[4096];
  for (;;) {
    rem = deadline - NowMs();
    if (rem <= 0 || !SetSocketTimeout(fd, SO_RCVTIMEO, rem)) {
      close(fd);
      return result;
    }
    ssize_t n = recv(fd, buffer, sizeof(buffer), 0);
    if (n > 0) {
      response.append(buffer, static_cast<size_t>(n));
    } else if (n == 0) {
      break;
    } else {
      if (errno == EINTR) continue;
      close(fd);
      return result;
    }
  }
  close(fd);

  size_t sep = response.find("\r\n\r\n");
  size_t body_start = 0;
  if (sep != std::string::npos) {
    body_start = sep + 4;
  } else {
    sep = response.find("\n\n");
    if (sep == std::string::npos) return result;
    body_start = sep + 2;
  }

  std::string headers = response.substr(0, sep);
  size_t sp = headers.find(' ');
  if (sp == std::string::npos) return result;
  while (sp < headers.size() && headers[sp] == ' ') ++sp;
  char* status_end = nullptr;
  long status_code = std::strtol(headers.c_str() + sp, &status_end, 10);
  if (status_end == headers.c_str() + sp || status_code <= 0) return result;

  if (status_code != 200) {
    result.kind = OutcomeKind::HttpError;
    result.detail = static_cast<int64_t>(status_code);
    return result;
  }

  std::string body = response.substr(body_start);
  if (HeaderContainsChunked(headers)) {
    std::string decoded;
    if (!DecodeChunked(body, decoded)) return result;
    body = std::move(decoded);
  }

  size_t start = 0;
  while (start < body.size() && std::isspace(static_cast<unsigned char>(body[start]))) ++start;
  size_t end = body.size();
  while (end > start && std::isspace(static_cast<unsigned char>(body[end - 1]))) --end;

  if (end > start) {
    std::string trimmed = body.substr(start, end - start);
    char* endp = nullptr;
    long long value = std::strtoll(trimmed.c_str(), &endp, 10);
    if (endp == trimmed.c_str() + trimmed.size()) {
      result.kind = OutcomeKind::Ok;
      result.detail = static_cast<int64_t>(value);
    }
  }
  return result;
}

static void ParseBaseUrl(const std::string& base_url, std::string& host, std::string& port, std::string& host_header) {
  size_t start = 0;
  if (base_url.rfind("http://", 0) == 0) start = 7;
  size_t slash = base_url.find('/', start);
  std::string authority = slash == std::string::npos ? base_url.substr(start) : base_url.substr(start, slash - start);
  size_t colon = authority.find(':');
  if (colon != std::string::npos) {
    host = authority.substr(0, colon);
    port = authority.substr(colon + 1);
    host_header = host + ":" + port;
  } else {
    host = authority;
    port = "80";
    host_header = host + ":80";
  }
}

int RunConcurrentTasks(const std::string& base_url, const std::string& jobs_path, size_t concurrency) {
  std::signal(SIGPIPE, SIG_IGN);
  if (concurrency < 1) concurrency = 1;

  std::string host;
  std::string port;
  Endpoint endpoint;
  ParseBaseUrl(base_url, host, port, endpoint.host_header);

  addrinfo hints{};
  hints.ai_family = AF_UNSPEC;
  hints.ai_socktype = SOCK_STREAM;
  addrinfo* res = nullptr;
  if (getaddrinfo(host.c_str(), port.c_str(), &hints, &res) != 0 || !res) {
    std::fprintf(stderr, "Failed to resolve %s:%s\n", host.c_str(), port.c_str());
    return 1;
  }
  std::memcpy(&endpoint.addr, res->ai_addr, res->ai_addrlen);
  endpoint.addrlen = res->ai_addrlen;
  endpoint.family = res->ai_family;
  endpoint.socktype = res->ai_socktype;
  endpoint.protocol = res->ai_protocol;
  freeaddrinfo(res);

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

  std::vector<JobResult> results(jobs.size());
  if (!jobs.empty()) {
    std::atomic<size_t> next_index{0};
    size_t worker_count = std::min(concurrency, jobs.size());
    std::vector<std::thread> workers;
    workers.reserve(worker_count);
    for (size_t w = 0; w < worker_count; ++w) {
      workers.emplace_back([&]() {
        for (;;) {
          size_t idx = next_index.fetch_add(1, std::memory_order_relaxed);
          if (idx >= jobs.size()) break;
          results[idx] = ExecuteJob(endpoint, jobs[idx]);
        }
      });
    }
    for (auto& worker : workers) worker.join();
    std::sort(results.begin(), results.end(), [](const JobResult& a, const JobResult& b) {
      return a.id < b.id;
    });
  }

  size_t completed = 0;
  size_t failed = 0;
  int64_t checksum = 0;
  for (const auto& item : results) {
    if (item.kind == OutcomeKind::Ok) {
      ++completed;
      checksum += item.detail;
      std::printf("%s ok %lld\n", item.id.c_str(), static_cast<long long>(item.detail));
    } else if (item.kind == OutcomeKind::HttpError) {
      ++failed;
      std::printf("%s http_error %lld\n", item.id.c_str(), static_cast<long long>(item.detail));
    } else {
      ++failed;
      std::printf("%s timeout\n", item.id.c_str());
    }
  }
  std::printf("completed %zu failed %zu checksum %lld\n",
              completed, failed, static_cast<long long>(checksum));
  return 0;
}
""";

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
  return Cpp.RunConcurrentTasks(Cpp.GetArg(1), Cpp.GetArg(2), concurrency as Cpp.size_t);
}
