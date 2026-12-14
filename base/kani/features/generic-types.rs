fn first_or_default<T: Copy>(items: &[T], fallback: T) -> T {
    items.first().copied().unwrap_or(fallback)
}

#[kani::proof]
fn verify_generic_types() {
    assert_eq!(first_or_default(&[10, 20], 0), 10);
    assert_eq!(first_or_default::<&str>(&[], "none"), "none");
}
