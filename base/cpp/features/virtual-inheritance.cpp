#include <iostream>

struct Device { int id; explicit Device(int d) : id(d) {} };
struct Scanner : virtual Device { explicit Scanner(int d) : Device(d) {} };
struct Printer : virtual Device { explicit Printer(int d) : Device(d) {} };
struct Copier : Scanner, Printer {
    explicit Copier(int d) : Device(d), Scanner(d), Printer(d) {}
};

int main() {
    Copier copier{7};
    static_cast<Scanner&>(copier).id = 9;
    bool same_base = static_cast<Device*>(static_cast<Scanner*>(&copier)) ==
                     static_cast<Device*>(static_cast<Printer*>(&copier));
    std::cout << static_cast<Printer&>(copier).id << ' ' << std::boolalpha << same_base << '\n';
}
