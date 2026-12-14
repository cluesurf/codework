type Point2D = (f64, f64);

fn manhattan(point: Point2D) -> f64 {
    point.0.abs() + point.1.abs()
}

fn main() {
    assert_eq!(manhattan((3.0, 4.0)), 7.0);
}
