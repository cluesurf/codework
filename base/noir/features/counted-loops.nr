fn sum_squares<let END: u32>() -> u32 {
    let mut total: u32 = 0;
    for i in 1..(END + 1) {
        total += i * i;
    }
    total
}

#[test]
fn test_counted_loops() {
    assert_eq(sum_squares::<5>(), 55);
    assert_eq(sum_squares::<3>(), 14);
}
