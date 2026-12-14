use prusti_contracts::*;

#[pure]
#[requires(-10_000 <= a && a <= 10_000 && -10_000 <= b && b <= 10_000)]
#[ensures(result == a * a + b * b)]
fn square_sum(a: i32, b: i32) -> i32 {
    // Console I/O or global mutation inside `#[pure]` is rejected by Prusti.
    a * a + b * b
}

fn main() {
    assert_eq!(square_sum(3, 4), 25);
}
