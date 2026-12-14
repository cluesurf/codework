module Destructuring

data Point = point(int x, int y);

tuple[int, str] unpackDemo() {
    Point p = point(3, 4);
    tuple[str, int] entry = <"Ada", 42>;
    if (point(int x, int y) := p && <str name, int score> := entry) {
        return <x + y + score, name>;
    }
    return <0, "">;
}
