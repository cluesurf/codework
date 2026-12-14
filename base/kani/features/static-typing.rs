fn line_total(unit_price: i32, quantity: i32) -> i32 {
    unit_price * quantity
}

#[kani::proof]
fn verify_static_typing() {
    assert_eq!(line_total(15, 3), 45);

    let unit_price: i32 = kani::any();
    let quantity: i32 = kani::any();
    kani::assume((0..=1_000).contains(&unit_price) && (0..=1_000).contains(&quantity));
    assert!(line_total(unit_price, quantity) >= 0);
}
