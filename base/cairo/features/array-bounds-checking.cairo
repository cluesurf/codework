fn read_at(numbers: Span<u32>, index: usize) -> u32 {
    *numbers.at(index)
}

fn main() {
    let numbers = array![10_u32, 20, 30];
    assert_eq!(read_at(numbers.span(), 2), 30);
    assert_eq!(numbers.get(5).is_none(), true);
}

#[test]
#[should_panic(expected: ('Index out of bounds',))]
fn test_out_of_bounds_traps() {
    let numbers = array![10_u32, 20, 30];
    let _ = read_at(numbers.span(), 5);
}
