#include <cstdio>
#include <string>

std::string logHere() {
    return std::string{__FILE__} + ":" + std::to_string(__LINE__);
}

int main() {
    std::printf("%s\n", logHere().c_str());
}
