// `scarb cairo-language-server` provides hover type signature
// `pub fn greet(name: ByteArray) -> ByteArray` and go-to-definition over LSP.
pub fn greet(name: ByteArray) -> ByteArray {
    format!("Hello, {name}!")
}

fn main() {
    assert_eq!(greet("Ada"), "Hello, Ada!");
}
