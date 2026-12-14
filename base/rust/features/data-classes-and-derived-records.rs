#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let first = Point { x: 3, y: 4 };
    let second = Point { x: 3, y: 4 };
    let shifted = Point { y: 9, ..first };
    assert_eq!(first, second);
    assert_eq!(shifted, Point { x: 3, y: 9 });
    println!("{shifted:?}");
}
