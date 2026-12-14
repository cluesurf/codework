fn sum_even_range() -> u32 {
    let mut total: u32 = 0;
    for value in 2..11 {
        if value % 2 == 0 {
            total += value;
        }
    }
    total
}

#[test]
fn test_ranges() {
    assert_eq(sum_even_range(), 30);
}
