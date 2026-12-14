fn middle<A, B, C>(triple: (A, B, C)) -> B {
    let (_, second, _) = triple;
    second
}

#[kani::proof]
fn verify_wildcard_patterns() {
    assert_eq!(middle((1, 42, 9)), 42);
    assert_eq!(middle(("a", "b", "c")), "b");
}
