fn halvings(mut n: int) -> int {
    let mut steps = 0;
    while n > 1 {
        n = n / 2;
        steps = steps + 1;
    }
    return steps;
}
