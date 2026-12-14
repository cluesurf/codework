#include <cstdio>
#include <string>
#include <vector>

struct ScopeGuard {
    std::string name;
    std::vector<std::string>& log;

    ~ScopeGuard() {
        log.push_back("drop:" + name);
    }
};

int main() {
    std::vector<std::string> log;
    {
        ScopeGuard outer{"outer", log};
        {
            ScopeGuard inner{"inner", log};
        }
    }
    std::printf("%s %s\n", log[0].c_str(), log[1].c_str());
}
