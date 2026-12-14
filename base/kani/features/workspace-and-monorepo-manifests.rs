// Root Cargo.toml:
// [workspace]
// resolver = "2"
// members = ["math-lib", "app-bin"]
//
// Build with `cargo run -p app-bin` and verify all crates with `cargo kani --workspace`.
mod math_lib {
    pub fn add(first: i32, second: i32) -> i32 {
        first + second
    }
}

#[kani::proof]
fn verify_workspace_member() {
    assert_eq!(math_lib::add(2, 3), 5);
}

fn main() {
    println!("{}", math_lib::add(2, 3));
}
