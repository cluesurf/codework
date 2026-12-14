fn read_at(numbers: &[i32; 3], index: usize) -> i32 {
    numbers[index]
}

#[kani::proof]
fn verify_in_bounds_read() {
    let numbers = [10, 20, 30];
    assert_eq!(read_at(&numbers, 2), 30);

    let index: usize = kani::any();
    kani::assume(index < numbers.len());
    let _ = read_at(&numbers, index);
}

#[kani::proof]
#[kani::should_panic]
fn verify_out_of_bounds_traps() {
    let numbers = [10, 20, 30];
    let _ = read_at(&numbers, 5);
}
