#version 460 core

bool tryParsePort(int ascii[4], int len, out int port) {
    int acc = 0;
    for (int i = 0; i < len; i++) {
        if (ascii[i] < 48 || ascii[i] > 57) {
            port = 0;
            return false;
        }
        acc = acc * 10 + (ascii[i] - 48);
    }
    port = acc;
    return len > 0;
}

void main() {
    int p1, p2;
    bool ok1 = tryParsePort(int[4](56, 48, 56, 48), 4, p1); // true, p1 = 8080
    bool ok2 = tryParsePort(int[4](97, 98, 99, 0), 3, p2);  // false, p2 = 0
}
