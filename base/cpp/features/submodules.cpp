#include <cassert>
#include <iostream>

namespace math {
    int square(int x) {
        return x * x;
    }

    // Nested submodule invoked explicitly without running on normal use of math.
    namespace test {
        bool run() {
            assert(square(5) == 25);
            assert(square(-3) == 9);
            return true;
        }
    }
}

int main() {
    std::cout << math::square(5) << " test=" << std::boolalpha << math::test::run() << '\n';
}
