fn main(): i32 {
    const greeting: string = "Hello, \"world\"\n";
    const bytes: List<u8> = greeting.as_bytes();
    const ends_with_lf: bool = bytes.len() == 15 && bytes[bytes.len() - 1] == 10;
    return if ends_with_lf { 0 } else { 1 };
}
