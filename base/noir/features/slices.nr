fn sum_slice(values: [u32]) -> u32 {
    let mut total: u32 = 0;
    for value in values {
        total += value;
    }
    total
}

#[test]
fn test_slices() {
    let items: [u32; 5] = [10, 20, 30, 40, 50];
    let (_, without_first) = items.as_slice().pop_front();
    let (middle, _) = without_first.pop_back();

    assert_eq(middle, &[20, 30, 40]);
    assert_eq(sum_slice(middle), 90);
}
