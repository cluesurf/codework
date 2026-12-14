// Run the official static linter: cargo clippy -- -D warnings
// Writing `let temp = 5;` or `if flag == true` triggers `unused_variables` and `clippy::bool_comparison`.
fn is_ready(flag: bool) -> bool {
    flag
}

fn main() {
    println!("{}", is_ready(true));
}
