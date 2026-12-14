fn call_with_shadowed_base(adder: impl Fn(i32) -> i32) -> i32 {
    let base = 100;
    let _ = base;
    adder(5)
}

#[kani::proof]
fn verify_lexical_scope() {
    let base = 10;
    let add_base = |value: i32| value + base;
    assert_eq!(call_with_shadowed_base(add_base), 15);
}
