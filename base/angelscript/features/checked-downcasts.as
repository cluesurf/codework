interface AnyValue {}

class StringValue : AnyValue {
    string text;
    StringValue(const string &in text) { this.text = text; }
}

class IntValue : AnyValue {
    int number;
    IntValue(int number) { this.number = number; }
}

int stringLengthOrMinusOne(AnyValue@ value) {
    StringValue@ str = cast<StringValue>(value);
    if (str !is null) {
        return int(str.text.length());
    }
    return -1;
}

void main() {
    print(stringLengthOrMinusOne(StringValue("hello")) + " " + stringLengthOrMinusOne(IntValue(9)) + "\n");
}
