fn first_or_default<T: Clone>(items: &[T], fallback: T) -> T {
    match items.first() {
        Some(head) => head.clone(),
        None => fallback,
    }
}

fn main() {
    assert_eq!(first_or_default(&[10, 20], 0), 10);
    let empty: &[&str] = &[];
    assert_eq!(first_or_default(empty, "none"), "none");
}
