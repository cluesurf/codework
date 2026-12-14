#include <cstdio>
#include <string>

std::string greet(const std::string& name, const std::string& punctuation = "!") {
    return "Hello, " + name + punctuation;
}

int main() {
    std::printf("%s\n%s\n", greet("Ada").c_str(), greet("Ada", "?").c_str());
}
