fn second_value<A, B>(pair: (A, B)) -> B {
    let (_, second) = pair;
    second
}

#[test]
fn test_blank_discard_identifier() {
    assert_eq(second_value((10, 42)), 42);
    assert_eq(second_value(("skip", "keep")), "keep");
}
