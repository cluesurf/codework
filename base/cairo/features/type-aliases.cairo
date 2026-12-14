// Cairo uses deterministic fixed-point tenths (30 = 3.0, 40 = 4.0) instead of floats.
type Point2D = (i64, i64);

fn abs_i64(value: i64) -> i64 {
    if value < 0 { -value } else { value }
}

fn manhattan(point: Point2D) -> i64 {
    let (x, y) = point;
    abs_i64(x) + abs_i64(y)
}

fn main() {
    let plain_pair: (i64, i64) = (30, 40);
    assert_eq!(manhattan(plain_pair), 70);
}
