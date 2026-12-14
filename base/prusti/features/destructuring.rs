struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let Point { x, y } = Point { x: 3, y: 4 };
    let (name, score) = ("Ada", 42);
    assert_eq!((x, y), (3, 4));
    assert_eq!((name, score), ("Ada", 42));
}
