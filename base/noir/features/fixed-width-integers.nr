#[test]
fn test_fixed_width_integers() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1_000_000_000_000;

    assert_eq(small, 127);
    assert_eq(port, 65535);
    assert_eq(counter, 1_000_000_000_000);
    assert_eq((small as Field).to_be_bytes::<1>().len(), 1);
    assert_eq((port as Field).to_be_bytes::<2>().len(), 2);
    assert_eq((counter as Field).to_be_bytes::<8>().len(), 8);
}
