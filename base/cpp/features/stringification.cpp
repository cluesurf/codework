#include <iostream>
#include <string>

#define SHOW_EXPR(expr) (std::string(#expr) + " = " + std::to_string(expr))

int main() {
    std::cout << SHOW_EXPR(2 + 3) << '\n' << SHOW_EXPR(4 * 5) << '\n';
}
