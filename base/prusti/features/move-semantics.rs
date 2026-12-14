fn consume(text: String) -> usize {
    text.len()
}

fn main() {
    let owned_text = String::from("hello");
    let length = consume(owned_text);
    // Reading `owned_text` here fails compilation (E0382: borrow of moved value).
    assert_eq!(length, 5);
}
