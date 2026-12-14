struct Point {
    x: i32,
    y: i32,
}

#[kani::proof]
fn verify_destructuring() {
    let point = Point { x: 3, y: 4 };
    let Point { x, y } = point;
    let (name, score) = ("Ada", 42);

    assert_eq!(x, 3);
    assert_eq!(y, 4);
    assert_eq!(name, "Ada");
    assert_eq!(score, 42);
}
