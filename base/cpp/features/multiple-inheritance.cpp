#include <array>
#include <iostream>
#include <string_view>

struct Printable {
    std::string_view print_label() const { return "label"; }
};

struct Serializable {
    std::array<int, 2> to_bytes() const { return {1, 2}; }
};

struct Document : Printable, Serializable {};

int main() {
    Document doc;
    auto bytes = doc.to_bytes();
    std::cout << doc.print_label() << " [" << bytes[0] << ", " << bytes[1] << "]\n";
}
