/// Doubles an integer value.
///
/// # Parameters
/// - `number`: input integer within safe doubling bounds.
///
/// # Returns
/// Twice `number`.
pub fn double(number: i32) -> i32 {
    number * 2
}

#[kani::proof]
fn verify_double() {
    assert_eq!(double(6), 12);
    let number: i32 = kani::any();
    kani::assume((-1_000_000..=1_000_000).contains(&number));
    assert_eq!(double(number), number + number);
}
