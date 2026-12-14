import core.lifetime : move;
import std.stdio : writeln;

struct OwnedBuffer {
    string text;
    @disable this(this);
}

size_t consume(OwnedBuffer buffer) {
    return buffer.text.length;
}

void main() {
    auto ownedText = OwnedBuffer("hello");
    // consume(ownedText); // compile error: struct OwnedBuffer is not copyable
    size_t length = consume(move(ownedText));
    writeln(length);
}
