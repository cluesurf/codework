#include <iostream>
#include <memory>
#include <string>
#include <vector>

class TrackedBuffer {
    std::string label;
    std::vector<std::string>& log;

public:
    TrackedBuffer(std::string name, std::vector<std::string>& target)
        : label(std::move(name)), log(target) {}
    ~TrackedBuffer() { log.push_back("deinit:" + label); }
};

int main() {
    std::vector<std::string> log;
    auto first = std::make_shared<TrackedBuffer>("alpha", log);
    auto second = first;

    first.reset();
    std::cout << "after_first=" << log.size() << ' ';
    second.reset();
    std::cout << "after_second=" << log.front() << '\n';
}
