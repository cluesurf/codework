#[kani::proof]
fn verify_raw_pointers() {
    let mut count = 10;
    let pointer: *mut i32 = &mut count;

    // Kani checks alignment, validity, and aliasing of raw pointer dereferences.
    unsafe {
        *pointer = 25;
    }
    assert_eq!(count, 25);
}
