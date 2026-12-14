#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Point {
    x: i32,
    y: i32,
}

#[kani::proof]
fn verify_derived_records() {
    let first = Point { x: 3, y: 4 };
    let second = Point { x: 3, y: 4 };
    let moved = Point { y: 9, ..first };

    assert_eq!(first, second);
    assert_eq!(moved, Point { x: 3, y: 9 });
    assert_eq!(format!("{moved:?}"), "Point { x: 3, y: 9 }");
}
