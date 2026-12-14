fn halvings(start: int) -> int {
    let mut n: int = start;
    let mut steps: int = 0;
    while n > 1 {
        n = n / 2;
        steps += 1;
    }
    return steps;
}

fn main() {
    print(halvings(16));
    print(halvings(1));
}
