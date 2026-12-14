int parse_strict(string text) {
    int value;
    string trailing;
    if (sscanf(text, "%d%s", value, trailing) != 2 || sizeof(trailing) > 0) {
        error("Invalid integer: %s\n", text);
    }
    return value;
}

int parse_or_default(string text, int fallback) {
    return catch { return parse_strict(text); } ? fallback : 0;
}

int main() {
    write("%d %d\n", parse_or_default("42", 0), parse_or_default("bad", 0));
    return 0;
}
