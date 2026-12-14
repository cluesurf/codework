// #[rustus::compile] transpiles typed Rust ASTs into Scalus Intermediate Representation
// (SIR) before lowering to Plutus Core while preserving identical native execution.
#[rustus::compile]
pub fn greet(name: &str) -> String {
    format!("Hello, {}!", name)
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
