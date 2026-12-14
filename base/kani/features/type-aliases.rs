type Point2D = (f64, f64);

fn manhattan(point: Point2D) -> f64 {
    point.0.abs() + point.1.abs()
}

#[kani::proof]
fn verify_type_aliases() {
    let plain_tuple: (f64, f64) = (3.0, 4.0);
    assert_eq!(manhattan(plain_tuple), 7.0);
}
