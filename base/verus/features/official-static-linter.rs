// Official static linter command: cargo clippy -- -D warnings
// Clippy flags `let temp = 5;` (unused_variables) and `if flag == true` (clippy::bool_comparison).
use vstd::prelude::*;

verus! {

pub fn select_value(flag: bool) -> (result: i32)
    ensures
        flag ==> result == 1,
        !flag ==> result == 0,
{
    // Lint-clean form after removing unused `temp` and simplifying `flag == true`.
    if flag {
        1
    } else {
        0
    }
}

} // verus!

fn main() {
    assert_eq!(select_value(true), 1);
    assert_eq!(select_value(false), 0);
}
