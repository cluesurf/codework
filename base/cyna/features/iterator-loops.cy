fn total_word_length(): i64 {
    const words: List<string> = ["ant", "bear", "cat"];
    var total: i64 = 0;
    for word in words {
        total = total + word.len();
    }
    return total;
}

fn main(): i32 {
    return if total_word_length() == 10 { 0 } else { 1 };
}
