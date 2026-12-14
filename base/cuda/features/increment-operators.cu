#include <cstdio>

int main() {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    std::printf("before=%d after=%d counter=%d\n", before, after, counter);
}
