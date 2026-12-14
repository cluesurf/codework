#include <cstdio>

int main() {
    int level = 1;
    auto readSnapshot = [level]() { return level; };
    auto readLive = [&level]() { return level; };

    level = 9;
    std::printf("snapshot=%d live=%d\n", readSnapshot(), readLive());
}
