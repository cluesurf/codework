fn read_at(numbers: [u32; 3], index: u32) -> u32 {
    numbers[index]
}

#[test]
fn test_valid_index() {
    assert_eq(read_at([10, 20, 30], 2), 30);
}

#[test(should_fail)]
fn test_out_of_bounds_traps() {
    let _ = read_at([10, 20, 30], 5);
}
