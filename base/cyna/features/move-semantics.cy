fn consume(text: ^string): i64 {
    return text.len();
}

fn main(): i32 {
    const buffer: ^string = new "hello";
    const length: i64 = consume(buffer);
    // const bad = buffer.len(); // compile error: use of moved owned pointer
    return if length == 5 { 0 } else { 1 };
}
