use prusti_contracts::*;

struct Point {
    x: i32,
    y: i32,
}

#[pure]
#[requires(-1_000_000 <= value && value <= 1_000_000)]
#[ensures(0 <= result && result <= 1_000_000)]
fn abs_value(value: i32) -> i32 {
    if value < 0 { -value } else { value }
}

#[requires(-1_000_000 <= x && x <= 1_000_000 && -1_000_000 <= y && y <= 1_000_000)]
#[ensures(result >= 0)]
fn manhattan(Point { x, y }: Point) -> i32 {
    abs_value(x) + abs_value(y)
}

fn main() {
    assert_eq!(manhattan(Point { x: -3, y: 4 }), 7);
    assert_eq!(manhattan(Point { x: 0, y: 5 }), 5);
}
