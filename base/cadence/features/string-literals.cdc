access(all) fun main(): Bool {
    let greeting: String = "Hello, \"world\"\n"
    let expectedLength = greeting.length == 15
    let newline: Character = "\n"
    let endsWithNewline = greeting[greeting.length - 1] == newline
    return expectedLength && endsWithNewline
}
