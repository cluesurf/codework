#include <iostream>
#include <string>
#include <unordered_map>

int main() {
    std::unordered_map<std::string, int> scores{
        {"ada", 95},
        {"lin", 88},
        {"sam", 91},
    };
    scores["lin"] = 92;
    std::cout << scores.at("lin") << ' ' << scores.at("ada") << '\n';
}
