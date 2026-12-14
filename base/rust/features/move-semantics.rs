fn consume(text: String) -> usize {
    text.len()
}

fn main() {
    let owned_text = String::from("hello");
    let length = consume(owned_text);
    // Reading `owned_text` after move fails to compile (E0382).
    println!("{length}");
}
