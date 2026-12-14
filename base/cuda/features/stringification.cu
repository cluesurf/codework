#include <cstdio>

#define SHOW_EXPR(expr) std::printf("%s = %d\n", #expr, (expr))

int main() {
    SHOW_EXPR(2 + 3);
    SHOW_EXPR(4 * 5);
}
