use std::panic::Location;

#[track_caller]
fn assert_positive(value: i32) -> (&'static str, u32) {
    assert!(value > 0, "value must be positive");
    let caller = Location::caller();
    (caller.file(), caller.line())
}

#[kani::proof]
fn verify_caller_location() {
    let expected_line = line!() + 1;
    let (file, line) = assert_positive(5);
    assert_eq!(file, file!());
    assert_eq!(line, expected_line);
}
