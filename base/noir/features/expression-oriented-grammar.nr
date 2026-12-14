fn parity(n: i32) -> [u8] {
    let label = if n % 2 == 0 {
        "even".as_bytes().as_slice()
    } else {
        "odd".as_bytes().as_slice()
    };
    label
}

#[test]
fn test_parity() {
    assert_eq(parity(4), "even".as_bytes().as_slice());
    assert_eq(parity(7), "odd".as_bytes().as_slice());
}
