func greet(_ name: String, _ punctuation: String = "!") -> String {
    "Hello, \(name)\(punctuation)"
}

print(greet("Ada"))
print(greet("Ada", "?"))
