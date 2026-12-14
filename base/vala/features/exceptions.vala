errordomain ParseError {
    NOT_POSITIVE
}

int parse_positive (string text) throws ParseError {
    int value;
    if (!int.try_parse (text, out value) || value <= 0) {
        throw new ParseError.NOT_POSITIVE (@"Expected positive integer, got '$text'");
    }
    return value;
}

int safe_positive (string text) {
    try {
        return parse_positive (text);
    } catch (ParseError error) {
        return 0;
    }
}

void main () {
    print ("%d %d\n", safe_positive ("12"), safe_positive ("-4"));
}
