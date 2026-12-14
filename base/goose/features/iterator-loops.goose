fn totalLength() -> i64 {
    let words = ["ant", "bear", "cat"];
    var total: i64 = 0;
    for word in words {
        total = total + word.len;
    }
    return total;
}

fn main() {
    print(totalLength()); // 10
}
