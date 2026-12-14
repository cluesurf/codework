fn first_or_default<T: Copy>(items: &[T], fallback: T) -> T {
    match items.first() {
        Some(&first) => first,
        None => fallback,
    }
}

fn main() {
    assert_eq!(first_or_default(&[10, 20], 0), 10);
    assert_eq!(first_or_default::<&str>(&[], "none"), "none");
}
