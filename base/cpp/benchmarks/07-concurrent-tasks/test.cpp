#include "code.cpp"
#include <csignal>
#include <fstream>
#include <iostream>
#include <sstream>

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

    std::vector<JobResult> results = runJobs(endpoint, jobs, concurrency);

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
