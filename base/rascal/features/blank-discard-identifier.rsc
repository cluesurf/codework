module Discard

int secondValue(tuple[str, int] pair) {
    if (<_, int second> := pair) {
        return second;
    }
    return 0;
}
