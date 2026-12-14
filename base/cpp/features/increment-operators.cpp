#include <iostream>

int main() {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    std::cout << "before=" << before << " after=" << after << " counter=" << counter << '\n';
}
