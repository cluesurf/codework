string greet(string name, string punctuation = "!") {
    return "Hello, " + name + punctuation;
}

int main() {
    write("%s | %s\n", greet("Ada"), greet("Ada", "?"));
    return 0;
}
