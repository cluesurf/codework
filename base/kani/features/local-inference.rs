fn summarize() -> usize {
    let count = 42;
    let scores = [1.5, 2.5];
    count + scores.len()
}

#[kani::proof]
fn verify_local_inference() {
    assert_eq!(summarize(), 44);
}
