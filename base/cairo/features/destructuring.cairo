#[derive(Copy, Drop)]
struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let point = Point { x: 3, y: 4 };
    let Point { x, y } = point;

    let pair: (ByteArray, u32) = ("Ada", 42);
    let (name, score) = pair;

    assert_eq!(x, 3);
    assert_eq!(y, 4);
    assert_eq!(name, "Ada");
    assert_eq!(score, 42);
}
