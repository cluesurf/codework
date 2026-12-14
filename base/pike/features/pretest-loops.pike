int halvings(int number) {
    int steps = 0;
    while (number > 1) {
        number /= 2;
        steps++;
    }
    return steps;
}

int main() {
    write("%d %d\n", halvings(16), halvings(1));
    return 0;
}
