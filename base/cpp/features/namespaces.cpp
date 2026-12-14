#include <iostream>
#include <string>
#include <string_view>

namespace csv {
std::string format(std::string_view a, std::string_view b) {
    return std::string(a) + "," + std::string(b);
}
}

namespace tsv {
std::string format(std::string_view a, std::string_view b) {
    return std::string(a) + "\t" + std::string(b);
}
}

int main() {
    std::cout << csv::format("a", "b") << '\n' << tsv::format("a", "b") << '\n';
}
