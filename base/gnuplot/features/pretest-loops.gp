do for [start in "16 1"] {
    n = int(start)
    steps = 0
    while (n > 1) {
        n = n / 2
        steps = steps + 1
    }
    print sprintf("halvings(%d)=%d", int(start), steps)
}
