#[kani::proof]
fn verify_tuples() {
    let pair: (&str, u16) = ("Ada", 1843);
    assert_eq!(pair.0, "Ada");
    assert_eq!(pair.1, 1843);
}
