#version 460 core

int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        steps += 1;
    }
    return steps; // halvings(1) == 0
}
