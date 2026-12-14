fn total_chars(words: Span<ByteArray>) -> usize {
    let mut total: usize = 0;
    for word in words {
        total += word.len();
    };
    total
}

fn main() {
    let words: Array<ByteArray> = array!["ant", "bear", "cat"];
    let empty: Array<ByteArray> = array![];

    assert_eq!(total_chars(words.span()), 10);
    assert_eq!(total_chars(empty.span()), 0);
}
