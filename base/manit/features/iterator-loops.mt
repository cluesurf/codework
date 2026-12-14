fn total_word_length() -> int {
    let words = ["ant", "bear", "cat"];
    let mut total = 0;
    for word in words {
        total = total + word.len();
    }
    return total;
}
