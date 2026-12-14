global base: u32 = 10;

fn add_base(x: u32) -> u32 {
    x + base
}

fn call_with_local_base() -> u32 {
    let base: u32 = 100;
    let _ = base;
    add_base(5)
}

#[test]
fn test_lexical_scope() {
    assert_eq(call_with_local_base(), 15);
}
