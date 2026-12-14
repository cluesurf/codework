#[test]
fn test_radix_literals() {
    let binary: u32 = 0b101010;
    let octal: u32 = 0o52;
    let hexadecimal: u32 = 0x2A;

    assert_eq(binary, 42);
    assert_eq(octal, 42);
    assert_eq(hexadecimal, 42);
    assert((binary == octal) & (octal == hexadecimal));
}
