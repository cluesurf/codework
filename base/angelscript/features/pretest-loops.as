int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        steps++;
    }
    return steps;
}

void main() {
    print(halvings(1) + " " + halvings(16) + "\n");
}
