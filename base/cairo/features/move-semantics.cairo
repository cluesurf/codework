fn consume(text: ByteArray) -> usize {
    text.len()
}

fn main() {
    let owned_text: ByteArray = "Cairo";
    let length = consume(owned_text);
    // Reading `owned_text` here is rejected at compile time because ownership moved.
    assert_eq!(length, 5);
}
