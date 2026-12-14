#include <array>
#include <cstdio>

struct Printable {
    const char* printLabel() const { return "label"; }
};

struct Serializable {
    std::array<int, 2> toBytes() const { return {1, 2}; }
};

struct Document : Printable, Serializable {};

int main() {
    Document document{};
    auto bytes = document.toBytes();
    std::printf("%s [%d, %d]\n", document.printLabel(), bytes[0], bytes[1]);
}
