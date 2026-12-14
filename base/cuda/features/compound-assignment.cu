#include <cstdio>

int getIndex(int& callCounter) {
    ++callCounter;
    return 1;
}

void bumpSlot(int* counts, int (*selectIndex)(int&), int& callCounter) {
    counts[selectIndex(callCounter)] += 5;
}

int main() {
    int counts[] = {10, 20};
    int callCounter = 0;
    bumpSlot(counts, getIndex, callCounter);
    std::printf("[%d, %d] calls=%d\n", counts[0], counts[1], callCounter);
}
