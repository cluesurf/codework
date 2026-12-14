use std::ops::Add;

// Monomorphized at compile time into distinct ACIR circuits per concrete width.
fn add_pair<T>(left: T, right: T) -> T where T: Add {
    left + right
}

#[test]
fn test_monomorphization() {
    let sum_32: i32 = add_pair::<i32>(4, 7);
    let sum_64: u64 = add_pair::<u64>(15, 30);

    assert_eq(sum_32, 11);
    assert_eq(sum_64, 45);
    assert_eq((sum_32 as Field).to_be_bytes::<4>().len(), 4);
    assert_eq((sum_64 as Field).to_be_bytes::<8>().len(), 8);
}
