function halvings(n) {
    local steps = 0;
    while (n > 1) {
        n = n / 2;
        steps++;
    }
    return steps;
}

print(halvings(1) + ", " + halvings(16) + "\n");
