// Run inline tests natively with zero external runner: nargo test
fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[test]
fn test_adds_integers() {
    assert_eq(add(2, 3), 5);
}
