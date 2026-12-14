const int MAX_RETRIES = 3;

int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

void main() {
    print(totalAttempts(2) + "\n");
}
