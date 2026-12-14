module strings

test "escaped quotes and newline in string literal" {
    let greeting = "Hello, \"world\"\n"
    assert greeting.starts_with("Hello")
    assert greeting.ends_with("\n")
    assert greeting.length == 15
}
