// Root Cargo.toml:
// [workspace]
// resolver = "2"
// members = ["math-lib", "app-bin"]
//
// Build and run across shared Cargo.lock: cargo run -p app-bin
mod math_lib {
    pub fn add(a: i32, b: i32) -> i32 { a + b }
}

fn main() {
    println!("{}", math_lib::add(2, 3));
}
