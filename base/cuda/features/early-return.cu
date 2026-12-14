#include <cstdio>

__host__ __device__ int firstEven(const int* numbers, int count) {
    for (int index = 0; index < count; ++index) {
        if (numbers[index] % 2 == 0) {
            return numbers[index];
        }
    }
    return -1;
}

int main() {
    const int first[] = {1, 3, 8, 10};
    const int second[] = {1, 3, 5};
    std::printf("%d %d\n", firstEven(first, 4), firstEven(second, 3));
}
