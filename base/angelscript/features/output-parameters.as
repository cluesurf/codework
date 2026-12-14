bool tryParsePort(const string &in text, int &out port) {
    uint consumed = 0;
    int parsed = parseInt(text, 10, consumed);
    if (consumed == text.length() && text.length() > 0) {
        port = parsed;
        return true;
    }
    port = 0;
    return false;
}

void main() {
    int port = 0;
    bool ok1 = tryParsePort("8080", port);
    print(ok1 + " " + port + "\n");
    bool ok2 = tryParsePort("abc", port);
    print(ok2 + " " + port + "\n");
}
