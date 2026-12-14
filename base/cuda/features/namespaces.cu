#include <cstdio>
#include <string>
#include <vector>

namespace csv {
std::string format(const std::vector<std::string>& items) {
    return items.empty() ? "" : items[0] + "," + items[1];
}
}

namespace tsv {
std::string format(const std::vector<std::string>& items) {
    return items.empty() ? "" : items[0] + "\t" + items[1];
}
}

int main() {
    std::vector<std::string> fields{"a", "b"};
    std::printf("%s | %s\n", csv::format(fields).c_str(), tsv::format(fields).c_str());
}
