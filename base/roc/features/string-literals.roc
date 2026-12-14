module [greeting]

greeting : Str
greeting = "Hello, \"world\"\n"

expect Str.count_utf8_bytes(greeting) == 15
expect Str.ends_with(greeting, "\n") == Bool.true
