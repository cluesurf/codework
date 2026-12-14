#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let origin = Point { x: 3, y: 4 };
    assert_eq!(origin, Point { x: 3, y: 4 });
    let shifted = Point { y: 9, ..origin };
    assert_eq!(shifted, Point { x: 3, y: 9 });
    assert_eq!(format!("{shifted:?}"), "Point { x: 3, y: 9 }");
}
