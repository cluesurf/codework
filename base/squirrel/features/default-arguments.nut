function greet(name, punctuation = "!") {
    return "Hello, " + name + punctuation;
}

print(greet("Ada") + "\n");
print(greet("Ada", "?") + "\n");
