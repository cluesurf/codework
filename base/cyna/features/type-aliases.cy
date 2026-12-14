type Point2D = (f64, f64);

fn manhattan(p: Point2D): f64 {
    return p.0 + p.1;
}

fn main(): i32 {
    const raw_pair: (f64, f64) = (3.0, 4.0);
    return if manhattan(raw_pair) == 7.0 { 0 } else { 1 };
}
