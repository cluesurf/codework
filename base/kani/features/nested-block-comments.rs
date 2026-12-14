fn active_value() -> i32 {
    /* outer disabled calculation
    let legacy = /* inner disabled constant 99 */ 100;
    return legacy;
    */
    42
}

#[kani::proof]
fn verify_active_value() {
    assert_eq!(active_value(), 42);
}
