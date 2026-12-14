import std.stdio : writeln;

enum bool isOrdered(T) = is(typeof(T.init < T.init) == bool);

T largest(T)(T first, T second) if (isOrdered!T) {
    return first > second ? first : second;
}

struct Token {}

void main() {
    writeln(largest(7, 12));
    writeln(largest("apple", "pear"));
    // largest(Token(), Token()); // compile error: template constraint isOrdered!Token failed
}
