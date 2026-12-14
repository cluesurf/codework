#[kani::proof]
fn verify_pointer_arithmetic() {
    let values = [10, 20, 30, 40];
    let pointer = values.as_ptr();

    // Kani verifies raw pointer bounds and provenance during pointer arithmetic.
    unsafe {
        let element = *pointer.add(2);
        let distance = pointer.add(3).offset_from(pointer);
        assert_eq!(element, 30);
        assert_eq!(distance, 3);
    }
}
