#include <cstdio>
#include <stdexcept>
#include <string>

// Host code uses C++ exceptions; device kernels use status-code out-parameters.
int parsePositive(const std::string& text) {
    int value = std::stoi(text);
    if (value <= 0) {
        throw std::invalid_argument("must be positive");
    }
    return value;
}

int safePositive(const std::string& text) {
    try {
        return parsePositive(text);
    } catch (const std::exception&) {
        return 0;
    }
}

__device__ bool devicePositive(int value, int* out) {
    if (value <= 0) return false;
    *out = value;
    return true;
}

int main() {
    std::printf("%d %d\n", safePositive("12"), safePositive("-4"));
}
