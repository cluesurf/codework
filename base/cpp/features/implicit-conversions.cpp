#include <iostream>
#include <string>

struct Meters {
    int value;
    Meters(int raw) : value(raw) {}
};

std::string walk_distance(Meters distance) {
    return std::to_string(distance.value) + "m";
}

int main() {
    std::cout << walk_distance(5) << ' ' << walk_distance(Meters{12}) << '\n';
}
