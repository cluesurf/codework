fn consume(text: String) -> usize {
    text.len()
}

#[kani::proof]
fn verify_move_semantics() {
    let owned_text = String::from("hello");
    let length = consume(owned_text);
    // Reading `owned_text` after the move is rejected at compile time (E0382).
    assert_eq!(length, 5);
}
