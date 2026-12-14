use std::panic::Location;

#[track_caller]
fn assert_positive(number: i32) -> (&'static str, u32) {
    assert!(number > 0, "number must be positive");
    let caller = Location::caller();
    (caller.file(), caller.line())
}

fn main() {
    let expected_line = line!() + 1;
    let (file, line) = assert_positive(5);
    assert!(!file.is_empty());
    assert_eq!(line, expected_line);
}
