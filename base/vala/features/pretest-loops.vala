int halvings (int value) {
    int current = value;
    int steps = 0;
    while (current > 1) {
        current /= 2;
        steps++;
    }
    return steps;
}

void main () {
    print ("%d %d\n", halvings (16), halvings (1));
}
