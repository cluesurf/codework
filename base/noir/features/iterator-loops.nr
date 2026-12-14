fn total_characters<let N: u32>(words: [[u8]; N]) -> u32 {
    let mut total: u32 = 0;
    for word in words {
        total += word.len();
    }
    total
}

#[test]
fn test_iterator_loops() {
    let words = [
        "ant".as_bytes().as_slice(),
        "bear".as_bytes().as_slice(),
        "cat".as_bytes().as_slice(),
    ];
    let empty: [[u8]; 0] = [];
    assert_eq(total_characters(words), 10);
    assert_eq(total_characters(empty), 0);
}
