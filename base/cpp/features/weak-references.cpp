#include <iostream>
#include <memory>
#include <string>

struct Node {
    std::string name;
};

int main() {
    auto strong = std::make_shared<Node>(Node{"cache"});
    std::weak_ptr<Node> weakNode = strong;

    std::string before = "none";
    if (auto alive = weakNode.lock()) {
        before = alive->name;
    }

    strong.reset();
    bool stillAlive = weakNode.lock() != nullptr;

    std::cout << std::boolalpha
              << "before=" << before << " after=" << stillAlive << '\n';
}
