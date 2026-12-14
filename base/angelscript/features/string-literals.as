void main() {
    string greeting = "Hello, \"world\"\n";
    bool endsWithNewline = greeting.substr(greeting.length() - 1) == "\n";
    print("len=" + greeting.length() + " newline=" + endsWithNewline + "\n");
}
