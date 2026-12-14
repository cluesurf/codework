#include <cstdio>
#include <utility>

struct Point {
    int x;
    int y;
};

int main() {
    Point point{3, 4};
    auto [x, y] = point;
    auto [name, score] = std::pair<const char*, int>{"Ada", 42};
    std::printf("x=%d y=%d name=%s score=%d\n", x, y, name, score);
}
