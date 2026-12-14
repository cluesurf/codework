fn main() {
    let greeting = "Hello, \"world\"\n";
    let hasNewline = greeting[greeting.len - 1] == 10;
    print(greeting.len, " ", hasNewline);
}
