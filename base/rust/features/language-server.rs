// rust-analyzer provides hover signature `pub fn greet(name: &str) -> String`
// and go-to-definition across the workspace over LSP.
pub fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    println!("{}", greet("Ada"));
}
