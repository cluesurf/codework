#[kani::proof]
fn verify_immutability_default() {
    let base = 10;
    let next = base + 5;
    // base = 20; // compile error: cannot assign twice to immutable variable

    let mut count = 0;
    count += 1;
    count += 1;

    assert_eq!(base, 10);
    assert_eq!(next, 15);
    assert_eq!(count, 2);
}
