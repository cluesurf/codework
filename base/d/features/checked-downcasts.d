import std.stdio : writeln;

class TextBox {
    string value;

    this(string value) {
        this.value = value;
    }
}

class NumberBox {
    int value;

    this(int value) {
        this.value = value;
    }
}

ptrdiff_t stringLengthOrMinusOne(Object value) {
    if (auto textBox = cast(TextBox) value) {
        return cast(ptrdiff_t) textBox.value.length;
    }
    return -1;
}

void main() {
    writeln(stringLengthOrMinusOne(new TextBox("hello")));
    writeln(stringLengthOrMinusOne(new NumberBox(42)));
}
