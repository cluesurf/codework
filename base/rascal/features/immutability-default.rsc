module Immutability

// All Rascal values are immutable; variables hold references to immutable values
tuple[int, list[int], list[int]] demo() {
    int base = 10;
    int next = base + 5;
    list[int] original = [1, 2];
    list[int] updated = original + [3];
    int counter = 0;
    counter += 2;
    return <next + counter, original, updated>;
}
