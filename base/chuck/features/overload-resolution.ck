fun string describe(int value) {
    return "int: " + value;
}

fun string describe(string value) {
    return "text: " + value;
}

fun string describe(int first, int second) {
    return "pair: " + (first + second);
}

<<< describe(7), describe("ok"), describe(3, 4) >>>;
