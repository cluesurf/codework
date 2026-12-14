fn total_chars(words: &[&str]) -> usize {
    let mut total = 0;
    for word in words {
        total += word.len();
    }
    total
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_iterator_loops() {
    assert_eq!(total_chars(&["ant", "bear", "cat"]), 10);
    assert_eq!(total_chars(&[]), 0);
}
