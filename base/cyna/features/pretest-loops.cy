fn halvings(n: i64): i64 {
    var value: i64 = n;
    var steps: i64 = 0;
    while value > 1 {
        value = value / 2;
        steps = steps + 1;
    }
    return steps;
}

fn main(): i32 {
    return if halvings(1) == 0 && halvings(16) == 4 { 0 } else { 1 };
}
