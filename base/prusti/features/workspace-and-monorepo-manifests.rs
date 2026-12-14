// Root Cargo.toml:
// [workspace]
// resolver = "2"
// members = ["math-lib", "app-bin"]
//
// Build both members with one shared Cargo.lock: cargo build --workspace
mod math_lib {
    pub fn add(left: i32, right: i32) -> i32 {
        left + right
    }
}

fn main() {
    assert_eq!(math_lib::add(2, 3), 5);
}
