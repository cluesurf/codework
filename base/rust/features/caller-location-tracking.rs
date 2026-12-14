use std::panic::Location;

#[track_caller]
fn assert_positive(n: i32) -> (&'static str, u32) {
    assert!(n > 0, "expected positive integer");
    let caller = Location::caller();
    (caller.file(), caller.line())
}

fn main() {
    let (file, line) = assert_positive(5);
    println!("{file}:{line}");
}
