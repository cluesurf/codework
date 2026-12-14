int parsePositive(const string &in text) {
    int value = parseInt(text);
    if (value <= 0) {
        throw("non-positive value: " + text);
    }
    return value;
}

int parseOrZero(const string &in text) {
    try {
        return parsePositive(text);
    } catch {
        return 0;
    }
}

void main() {
    print(parseOrZero("-4") + " " + parseOrZero("12") + "\n");
}
