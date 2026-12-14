#include <iostream>
#include <string>
#include <vector>

struct Node {
    std::string label;
    std::vector<int> values;
    bool operator==(const Node&) const = default;
};

int main() {
    Node left{"a", {1, 2}};
    Node matching{"a", {1, 2}};
    Node different{"a", {1, 3}};
    std::cout << std::boolalpha
              << (left == matching) << ' ' << (left == different) << '\n';
}
