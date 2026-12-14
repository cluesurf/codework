#include <iostream>
#include <string>
#include <vector>

struct ScopeGuard {
    std::string name;
    std::vector<std::string>& log;

    ~ScopeGuard() { log.push_back("drop:" + name); }
};

int main() {
    std::vector<std::string> log;
    {
        ScopeGuard outer{"outer", log};
        {
            ScopeGuard inner{"inner", log};
        }
    }
    for (const auto& entry : log) std::cout << entry << '\n';
}
