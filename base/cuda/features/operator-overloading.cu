#include <cstdio>

struct Vec2 {
    int x;
    int y;

    __host__ __device__ Vec2 operator+(const Vec2& other) const {
        return {x + other.x, y + other.y};
    }
};

int main() {
    Vec2 sum = Vec2{1, 2} + Vec2{3, 4};
    std::printf("Vec2(%d, %d)\n", sum.x, sum.y);
}
