#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

class MockLock {
    std::vector<std::string>& log;

public:
    explicit MockLock(std::vector<std::string>& target) : log(target) { log.push_back("acquired"); }
    ~MockLock() { log.push_back("released"); }
    MockLock(const MockLock&) = delete;
    MockLock& operator=(const MockLock&) = delete;
};

int main() {
    std::vector<std::string> normalLog;
    { MockLock guard{normalLog}; normalLog.push_back("work"); }
    std::vector<std::string> errorLog;
    try {
        MockLock guard{errorLog};
        throw std::runtime_error("failed");
    } catch (const std::runtime_error&) {}
    std::cout << normalLog.size() << ' ' << errorLog.size() << '\n';
}
