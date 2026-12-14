fn halvings(start: i32) -> i32 {
    var n: i32 = start;
    var steps: i32 = 0;
    while (n > 1) {
        n = n / 2;
        steps += 1;
    }
    return steps;
}
