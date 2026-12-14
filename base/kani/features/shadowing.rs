#[kani::proof]
fn verify_shadowing() {
    let value = "42";
    let value: i32 = value.parse().unwrap();
    let value = value * 2;
    assert_eq!(value, 84);
}
