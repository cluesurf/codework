int parse_positive(string text) {
    int value;
    string trailing;
    if (sscanf(text, "%d%s", value, trailing) != 2 || sizeof(trailing) > 0 || value <= 0) {
        error("Expected positive integer, got %s\n", text);
    }
    return value;
}

int safe_positive(string text) {
    int result = 0;
    mixed failure = catch {
        result = parse_positive(text);
    };
    if (failure) {
        return 0;
    }
    return result;
}

int main() {
    write("%d %d\n", safe_positive("12"), safe_positive("-4"));
    return 0;
}
