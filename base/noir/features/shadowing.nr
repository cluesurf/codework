fn parse_two_digits(text: str<2>) -> u32 {
    let bytes = text.as_bytes();
    ((bytes[0] - 48) as u32) * 10 + ((bytes[1] - 48) as u32)
}

#[test]
fn test_shadowing() {
    let value = "42";
    let value: u32 = parse_two_digits(value);
    let value: u32 = value * 2;
    assert_eq(value, 84);
}
