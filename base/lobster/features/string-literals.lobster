// Quoted string literal with escaped quotes and trailing line feed
let greeting = "Hello, \"world\"\n"
let ends_with_lf = greeting[greeting.length - 1] == '\n'

print(greeting.length)
print(ends_with_lf)
