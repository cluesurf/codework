fn one_million() -> u32 {
    1_000_000
}

#[test]
fn test_digit_separators() {
    let separated: u32 = 1_000_000;
    assert_eq(separated, 1000000);
    assert_eq(one_million(), 1000000);
}
