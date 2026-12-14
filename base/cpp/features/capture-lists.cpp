#include <iostream>

int main() {
    int level = 1;
    auto read_snapshot = [level]() { return level; };
    auto read_live = [&level]() { return level; };
    level = 9;
    std::cout << read_snapshot() << ' ' << read_live() << '\n';
}
