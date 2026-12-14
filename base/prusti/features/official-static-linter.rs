// Run the official static linter: cargo clippy -- -D warnings
// Clippy flags unused locals (`let temp = 5;`) and redundant checks (`flag == true`).
fn check_flag(flag: bool) -> bool {
    flag
}

fn main() {
    assert!(check_flag(true));
    assert!(!check_flag(false));
}
