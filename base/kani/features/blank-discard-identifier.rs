fn second_value<A, B>(pair: (A, B)) -> B {
    let (_, second) = pair;
    second
}

#[kani::proof]
fn verify_blank_discard() {
    assert_eq!(second_value((10, 42)), 42);
    assert_eq!(second_value(("skip", "keep")), "keep");

    let first: i32 = kani::any();
    let second: i32 = kani::any();
    assert_eq!(second_value((first, second)), second);
}
