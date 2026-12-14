constant MAX_RETRIES = 3;

int total_attempts(int extra) {
    return MAX_RETRIES + extra;
}

int main() {
    write("%d\n", total_attempts(2));
    return 0;
}
