fun int halvings(int n) {
    0 => int steps;
    while (n > 1) {
        n / 2 => n;
        steps++;
    }
    return steps;
}

<<< halvings(1), halvings(8) >>>; // 0 3
