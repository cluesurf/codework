#include <cstdio>

__host__ __device__ int updateScore() {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

int main() {
    std::printf("%d\n", updateScore());
}
