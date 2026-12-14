#include <algorithm>
#include <arpa/inet.h>
#include <atomic>
#include <cctype>
#include <cerrno>
#include <chrono>
#include <csignal>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <netdb.h>
#include <sstream>
#include <string>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/types.h>
#include <thread>
#include <unistd.h>
#include <vector>

struct Job {
    std::string id;
    int64_t timeoutMs;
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
    std::string hostHeader;
};

static int64_t nowMs() {
    auto now = std::chrono::steady_clock::now().time_since_epoch();
    return std::chrono::duration_cast<std::chrono::milliseconds>(now).count();
}

static bool setSocketTimeout(int fd, int optname, int64_t ms) {
    if (ms < 1) ms = 1;
    timeval tv{};
    tv.tv_sec = static_cast<time_t>(ms / 1000);
    tv.tv_usec = static_cast<suseconds_t>((ms % 1000) * 1000);
    return setsockopt(fd, SOL_SOCKET, optname, &tv, sizeof(tv)) == 0;
}

static std::string percentEncode(const std::string& input) {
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

static bool headerContainsChunked(const std::string& headers) {
    size_t pos = 0;
    while (pos < headers.size()) {
        size_t end = headers.find('\n', pos);
        if (end == std::string::npos) end = headers.size();
        size_t lineEnd = end;
        if (lineEnd > pos && headers[lineEnd - 1] == '\r') --lineEnd;
        size_t colon = headers.find(':', pos);
        if (colon != std::string::npos && colon < lineEnd) {
            std::string key = headers.substr(pos, colon - pos);
            for (char& ch : key) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
            if (key == "transfer-encoding") {
                std::string val = headers.substr(colon + 1, lineEnd - (colon + 1));
                for (char& ch : val) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
                if (val.find("chunked") != std::string::npos) return true;
            }
        }
        pos = end < headers.size() ? end + 1 : headers.size();
    }
    return false;
}

static bool decodeChunked(const std::string& raw, std::string& out) {
    out.clear();
    size_t pos = 0;
    while (pos < raw.size()) {
        size_t crlf = raw.find("\r\n", pos);
        if (crlf == std::string::npos) return false;
        std::string sizeStr = raw.substr(pos, crlf - pos);
        size_t semi = sizeStr.find(';');
        if (semi != std::string::npos) sizeStr.resize(semi);
        char* endp = nullptr;
        unsigned long long chunkSize = std::strtoull(sizeStr.c_str(), &endp, 16);
        if (endp == sizeStr.c_str()) return false;
        pos = crlf + 2;
        if (chunkSize == 0) return true;
        if (pos + chunkSize > raw.size()) return false;
        out.append(raw, pos, static_cast<size_t>(chunkSize));
        pos += static_cast<size_t>(chunkSize);
        if (pos + 2 <= raw.size() && raw[pos] == '\r' && raw[pos + 1] == '\n') {
            pos += 2;
        }
    }
    return true;
}

static JobResult executeJob(const Endpoint& endpoint, const Job& job) {
    JobResult result;
    result.id = job.id;
    result.kind = OutcomeKind::Timeout;
    result.detail = 0;

    const int64_t deadline = nowMs() + job.timeoutMs;
    int64_t rem = deadline - nowMs();
    if (rem <= 0) return result;

    int fd = socket(endpoint.family, endpoint.socktype, endpoint.protocol);
    if (fd < 0) return result;

    if (!setSocketTimeout(fd, SO_SNDTIMEO, rem) || !setSocketTimeout(fd, SO_RCVTIMEO, rem)) {
        close(fd);
        return result;
    }

    if (connect(fd, reinterpret_cast<const sockaddr*>(&endpoint.addr), endpoint.addrlen) != 0) {
        close(fd);
        return result;
    }

    std::string request = "GET /job/" + percentEncode(job.id) +
                          " HTTP/1.1\r\nHost: " + endpoint.hostHeader +
                          "\r\nConnection: close\r\n\r\n";

    size_t sent = 0;
    while (sent < request.size()) {
        rem = deadline - nowMs();
        if (rem <= 0 || !setSocketTimeout(fd, SO_SNDTIMEO, rem)) {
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
        rem = deadline - nowMs();
        if (rem <= 0 || !setSocketTimeout(fd, SO_RCVTIMEO, rem)) {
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
    size_t bodyStart = 0;
    if (sep != std::string::npos) {
        bodyStart = sep + 4;
    } else {
        sep = response.find("\n\n");
        if (sep == std::string::npos) return result;
        bodyStart = sep + 2;
    }

    std::string headers = response.substr(0, sep);
    size_t sp = headers.find(' ');
    if (sp == std::string::npos) return result;
    while (sp < headers.size() && headers[sp] == ' ') ++sp;
    char* statusEnd = nullptr;
    long statusCode = std::strtol(headers.c_str() + sp, &statusEnd, 10);
    if (statusEnd == headers.c_str() + sp || statusCode <= 0) return result;

    if (statusCode != 200) {
        result.kind = OutcomeKind::HttpError;
        result.detail = static_cast<int64_t>(statusCode);
        return result;
    }

    std::string body = response.substr(bodyStart);
    if (headerContainsChunked(headers)) {
        std::string decoded;
        if (!decodeChunked(body, decoded)) return result;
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

static void parseBaseUrl(const std::string& baseUrl, std::string& host, std::string& port, std::string& hostHeader) {
    size_t start = 0;
    if (baseUrl.rfind("http://", 0) == 0) start = 7;
    size_t slash = baseUrl.find('/', start);
    std::string authority = slash == std::string::npos ? baseUrl.substr(start) : baseUrl.substr(start, slash - start);
    size_t colon = authority.find(':');
    if (colon != std::string::npos) {
        host = authority.substr(0, colon);
        port = authority.substr(colon + 1);
        hostHeader = host + ":" + port;
    } else {
        host = authority;
        port = "80";
        hostHeader = host + ":80";
    }
}

int main(int argc, char** argv) {
    if (argc < 3) {
        std::cerr << "Usage: program <base_url> <jobs_file> <concurrency>\n";
        return 1;
    }

    std::signal(SIGPIPE, SIG_IGN);

    std::string baseUrl = argv[1];
    std::string jobsPath = argv[2];
    size_t concurrency = 4;
    if (argc > 3) {
        long parsed = std::strtol(argv[3], nullptr, 10);
        concurrency = parsed > 1 ? static_cast<size_t>(parsed) : 1;
    }

    std::string host;
    std::string port;
    Endpoint endpoint;
    parseBaseUrl(baseUrl, host, port, endpoint.hostHeader);

    addrinfo hints{};
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;

    addrinfo* res = nullptr;
    if (getaddrinfo(host.c_str(), port.c_str(), &hints, &res) != 0 || !res) {
        std::cerr << "Failed to resolve " << host << ':' << port << '\n';
        return 1;
    }
    std::memcpy(&endpoint.addr, res->ai_addr, res->ai_addrlen);
    endpoint.addrlen = res->ai_addrlen;
    endpoint.family = res->ai_family;
    endpoint.socktype = res->ai_socktype;
    endpoint.protocol = res->ai_protocol;
    freeaddrinfo(res);

    std::ifstream input(jobsPath);
    if (!input) {
        std::cerr << "Failed to open " << jobsPath << '\n';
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
        int64_t timeoutMs = 0;
        if (iss >> id >> timeoutMs) {
            jobs.push_back(Job{std::move(id), timeoutMs});
        }
    }

    std::vector<JobResult> results(jobs.size());
    if (!jobs.empty()) {
        std::atomic<size_t> nextIndex{0};
        size_t workerCount = std::min(concurrency, jobs.size());
        std::vector<std::thread> workers;
        workers.reserve(workerCount);
        for (size_t w = 0; w < workerCount; ++w) {
            workers.emplace_back([&]() {
                for (;;) {
                    size_t idx = nextIndex.fetch_add(1, std::memory_order_relaxed);
                    if (idx >= jobs.size()) break;
                    results[idx] = executeJob(endpoint, jobs[idx]);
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

    for (const auto& resItem : results) {
        if (resItem.kind == OutcomeKind::Ok) {
            ++completed;
            checksum += resItem.detail;
            std::cout << resItem.id << " ok " << resItem.detail << '\n';
        } else if (resItem.kind == OutcomeKind::HttpError) {
            ++failed;
            std::cout << resItem.id << " http_error " << resItem.detail << '\n';
        } else {
            ++failed;
            std::cout << resItem.id << " timeout\n";
        }
    }
    std::cout << "completed " << completed << " failed " << failed << " checksum " << checksum << '\n';
    return 0;
}
