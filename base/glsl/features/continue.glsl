#version 460 core

int sumPositive() {
    int items[5] = int[5](3, -1, 4, -2, 5);
    int total = 0;
    for (int i = 0; i < 5; i++) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total; // 12
}
