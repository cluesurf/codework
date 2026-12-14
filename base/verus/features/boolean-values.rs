use vstd::prelude::*;

verus! {

pub fn check_flags(is_ready: bool, has_error: bool) -> (results: (bool, bool, bool))
    ensures
        results.0 == (is_ready && !has_error),
        results.1 == (!is_ready || has_error),
        !results.2,
{
    let can_proceed = is_ready && !has_error;
    let blocked = !is_ready || has_error;
    let impossible = false || (3i32 > 5);
    // Using an integer such as `if 1 { }` is rejected with E0308 (expected `bool`).
    (can_proceed, blocked, impossible)
}

} // verus!

fn main() {
    assert_eq!(check_flags(true, false), (true, false, false));
}
