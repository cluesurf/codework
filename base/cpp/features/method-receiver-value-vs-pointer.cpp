#include <iostream>

struct Counter {
    int count = 0;

    void increment_copy(this Counter self) {
        self.count += 1;
    }

    void increment_in_place() {
        this->count += 1;
    }
};

int main() {
    Counter counter;
    counter.increment_copy();
    std::cout << "after copy: " << counter.count << '\n';
    counter.increment_in_place();
    std::cout << "after pointer: " << counter.count << '\n';
}
