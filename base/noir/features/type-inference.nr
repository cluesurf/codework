fn sum_doubled() -> u32 {
    let values = [1, 2, 3];
    let doubled = values.map(|x| x * 2);
    doubled.fold(0, |accumulator, item| accumulator + item)
}

#[test]
fn test_type_inference() {
    assert_eq(sum_doubled(), 12);
}
