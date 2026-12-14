// Format in place with Cairo's official formatter: scarb fmt (cairo-format)
fn greet(name: ByteArray) -> ByteArray {
    format!("Hello, {name}!")
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
