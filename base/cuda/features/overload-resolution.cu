#include <cstdio>
#include <string>

std::string describe(int value) {
    return "int: " + std::to_string(value);
}

std::string describe(const std::string& value) {
    return "text: " + value;
}

std::string describe(int first, int second) {
    return "pair: " + std::to_string(first + second);
}

int main() {
    std::printf(
        "%s | %s | %s\n",
        describe(42).c_str(),
        describe(std::string{"hi"}).c_str(),
        describe(3, 4).c_str()
    );
}
