fn main() {
    let greeting: string = "Hello, \"world\"\n";
    let char_count: int = greeting.len();
    let ends_with_lf: bool = greeting.ends_with("\n");
    print(greeting);
    print((char_count, ends_with_lf));
}
