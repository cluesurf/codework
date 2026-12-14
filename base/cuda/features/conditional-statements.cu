#include <cstdio>
#include <string>
#include <vector>

void recordSign(int n, std::vector<std::string>& log) {
    if (n > 0) {
        log.push_back("pos");
    } else if (n == 0) {
        log.push_back("zero");
    } else {
        log.push_back("neg");
    }
}

int main() {
    std::vector<std::string> log;
    recordSign(4, log);
    recordSign(0, log);
    recordSign(-9, log);
    std::printf("%s %s %s\n", log[0].c_str(), log[1].c_str(), log[2].c_str());
}
