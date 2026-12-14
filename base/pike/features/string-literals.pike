int main() {
    string greeting = "Hello, \"world\"\n";
    int length = sizeof(greeting);
    int(0..1) ends_with_newline = greeting[-1] == '\n';
    write("length=%d newline=%d content=%s", length, ends_with_newline, greeting);
    return 0;
}
