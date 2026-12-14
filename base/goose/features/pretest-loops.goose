fn halvings(start: i32) -> i32 {
    var n = start;
    var steps = 0;
    while n > 1 {
        n = n / 2;
        steps = steps + 1;
    }
    return steps;
}

fn main() {
    print(halvings(1), " ", halvings(16)); // 0 4
}
