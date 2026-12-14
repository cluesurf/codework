#include <iostream>

struct Node {
    int value;
    bool operator==(const Node&) const = default;
};

bool isSameIdentity(const Node& left, const Node& right) {
    return &left == &right;
}

int main() {
    Node first{1};
    Node second{1};
    Node& same = first;
    std::cout << std::boolalpha
              << "equal=" << (first == second)
              << " same=" << isSameIdentity(first, same)
              << " distinct=" << isSameIdentity(first, second) << '\n';
}
