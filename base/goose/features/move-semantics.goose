fn consume(text: u8[>..]) -> i64 {
    return text.len;
}

fn main() {
    var message: u8[>..] = "hello";
    let count = consume(move message);
    // print(message); // compile error: value was moved
    print(count); // 5
}
