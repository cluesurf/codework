fn total_chars(words: &[&str]) -> usize {
    let mut total = 0;
    for word in words {
        total += word.len();
    }
    total
}

fn main() {
    println!("{} {}", total_chars(&["ant", "bear", "cat"]), total_chars(&[]));
}
