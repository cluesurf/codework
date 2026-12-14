#include <iostream>
#include <string>
#include <vector>

void record_sign(int n, std::vector<std::string>& log) {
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
    record_sign(4, log);
    record_sign(0, log);
    record_sign(-9, log);
    for (const auto& entry : log) std::cout << entry << ' ';
    std::cout << '\n';
}
