// Noir uses exact integers and Field rather than IEEE floats.
type Point2D = (i64, i64);

fn absolute_value(n: i64) -> i64 {
    if n < 0 { -n } else { n }
}

fn manhattan(point: Point2D) -> i64 {
    absolute_value(point.0) + absolute_value(point.1)
}

#[test]
fn test_type_aliases() {
    let coordinates: (i64, i64) = (3, 4);
    assert_eq(manhattan(coordinates), 7);
}
