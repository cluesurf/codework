fn main() {
    let pair = (2_i32, 5_i32);
    let (x, y) = pair;
    assert_eq!(x, 2);
    assert_eq!(y, 5);

    // Refutable patterns are rejected in `let` bindings at compile time:
    // let Option::Some(value) = Option::Some(1_i32);
    let maybe: Option<i32> = Option::Some(1);
    if let Option::Some(value) = maybe {
        assert_eq!(value, 1);
    }
}
