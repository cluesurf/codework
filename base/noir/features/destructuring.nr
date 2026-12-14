struct Point {
    x: u32,
    y: u32,
}

#[test]
fn test_destructuring() {
    let Point { x, y } = Point { x: 3, y: 4 };
    let (name, score) = ("Ada", 42);

    assert_eq(x, 3);
    assert_eq(y, 4);
    assert_eq(name, "Ada");
    assert_eq(score, 42);
}
