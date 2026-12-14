#include <iostream>
#include <memory>
#include <string>

struct Node {
    std::string name;
};

int main() {
    auto strong = std::make_shared<Node>(Node{"cache"});
    std::weak_ptr<Node> weakNode = strong;

    auto alive = weakNode.lock();
    strong.reset();
    auto expired = weakNode.lock();

    std::cout << std::boolalpha
              << "before=" << (alive != nullptr ? alive->name : "none")
              << " after=" << (expired != nullptr) << '\n';
}
