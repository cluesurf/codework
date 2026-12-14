fn total_chars(words: [string]) -> int {
    let mut count: int = 0;
    for word in words {
        count += word.len();
    }
    return count;
}

fn main() {
    let words = ["ant", "bear", "cat"];
    print(total_chars(words));
    print(total_chars([]));
}
