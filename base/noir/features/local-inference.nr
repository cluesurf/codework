// Noir uses exact integer and Field types; scores are fixed-point tenths (1.5, 2.5).
fn summarize() -> u32 {
    let count = 42;
    let scores = [15, 25];
    count + scores.len()
}

#[test]
fn test_local_inference() {
    assert_eq(summarize(), 44);
}
