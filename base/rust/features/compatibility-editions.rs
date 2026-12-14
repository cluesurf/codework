// Library crate uses `edition = "2021"` in Cargo.toml while binary crate uses `edition = "2024"`.
// Cargo compiles each crate under its own edition and links them into one binary.
mod edition_2021_lib {
    pub fn greet() -> &'static str {
        "hello"
    }
}

fn main() {
    println!("{}", edition_2021_lib::greet());
}
