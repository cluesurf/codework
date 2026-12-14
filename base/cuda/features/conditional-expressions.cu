#include <cstdio>

__host__ __device__ const char* classify(int temperature) {
    const char* const tier = (temperature >= 30) ? "hot"
                           : (temperature >= 15) ? "mild"
                                                 : "cold";
    return tier;
}

int main() {
    std::printf("%s %s %s\n", classify(32), classify(20), classify(5));
}
