#version 460 core

const int MAX_RETRIES = 3;

int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

void main() {
    int attempts = totalAttempts(2); // 5
}
