fn main() {
    let pair = (2, 5);
    let (x, y) = pair;
    assert_eq!((x, y), (2, 5));

    let maybe: Option<i32> = Some(9);
    // `let Some(value) = maybe;` is rejected at compile time (E0005: refutable pattern).
    assert_eq!(maybe, Some(9));
}
