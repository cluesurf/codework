// Run the official static linter: scarb lint (cairo-lint)
// Writing `let temp = 5_u32;` or `if flag == true` reports unused-variable
// and redundant boolean comparison warnings with suggested fixes.
fn is_ready(flag: bool) -> bool {
    flag
}

fn main() {
    assert_eq!(is_ready(true), true);
}
