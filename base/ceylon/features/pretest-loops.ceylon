Integer halvings(Integer start) {
    variable Integer current = start;
    variable Integer steps = 0;
    while (current > 1) {
        current = current / 2;
        steps += 1;
    }
    return steps;
}

shared void run() {
    print(halvings(16));
    print(halvings(1));
}
