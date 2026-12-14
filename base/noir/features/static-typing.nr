fn line_total(unit_price: u32, quantity: u32) -> u32 {
    unit_price * quantity
}

#[test]
fn test_static_typing() {
    assert_eq(line_total(15, 3), 45);
    // line_total("15", 3); // compile error: expected u32, found str<2>
}
