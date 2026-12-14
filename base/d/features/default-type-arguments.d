import std.stdio : writeln;

struct Container(T = string) {
    T value;
}

void main() {
    auto textBox = Container!()("ready");
    auto numberBox = Container!int(42);
    writeln(textBox.value, " ", numberBox.value);
}
