#include <cstdio>

// Compile AOT to native binary: nvcc -O2 native-compilation.cu -o hello
int main() {
    std::printf("Hello, Ada!\n");
    return 0;
}
