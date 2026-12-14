#version 460 core

// Doubles the supplied integer value
int doubleValue(int n) {
    return 2 * n; // multiply input by 2
}

void main() {
    int result = doubleValue(21); // 42
}
