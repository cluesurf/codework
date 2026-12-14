// Format in place with the official formatter: rustfmt src/main.rs (or cargo fmt)
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    println!("{}", greet("Ada"));
}
