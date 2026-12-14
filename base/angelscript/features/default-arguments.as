string greet(const string &in name, const string &in punctuation = "!") {
    return "Hello, " + name + punctuation;
}

void main() {
    print(greet("Ada") + "\n");
    print(greet("Ada", "?") + "\n");
}
