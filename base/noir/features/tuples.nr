#[test]
fn test_tuples() {
    let entry: (str<3>, u32) = ("Ada", 1843);
    assert_eq(entry.0, "Ada");
    assert_eq(entry.1, 1843);
}
