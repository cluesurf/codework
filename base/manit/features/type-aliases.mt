type Point2D = (f64, f64);

fn manhattan(p: Point2D) -> f64 {
    return p.0 + p.1;
}

fn main() -> f64 {
    let raw: (f64, f64) = (3.0, 4.0);
    return manhattan(raw);
}
