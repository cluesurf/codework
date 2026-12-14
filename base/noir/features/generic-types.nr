fn first_or_default<T>(items: [T], fallback: T) -> T {
    if items.len() > 0 {
        items[0]
    } else {
        fallback
    }
}

#[test]
fn test_generic_types() {
    let numbers: [u32] = &[10, 20];
    let empty_words: [str<4>] = &[];
    assert_eq(first_or_default(numbers, 0), 10);
    assert_eq(first_or_default(empty_words, "none"), "none");
}
