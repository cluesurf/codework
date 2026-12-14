import std.stdio : writeln;

mixin template GreetMixin(T) {
    T label() const {
        return tag;
    }
}

struct Card {
    string tag;
    mixin GreetMixin!string;
}

void main() {
    auto card = Card("gold");
    writeln(card.label());
}
