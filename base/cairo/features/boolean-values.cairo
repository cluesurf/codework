fn main() {
    let is_ready: bool = true;
    let has_error: bool = false;

    assert_eq!(is_ready && !has_error, true);
    assert_eq!(!is_ready || has_error, false);
    assert_eq!(false || (3_u32 > 5_u32), false);
    // Integers cannot stand in for booleans: `if 1_u32 {}` fails type checking.
}
