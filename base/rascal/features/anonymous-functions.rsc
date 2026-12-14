module Closures

int(int) makeAdder(int step) {
    return int(int x) { return x + step; };
}

int testAdder() {
    int(int) addFive = makeAdder(5);
    return addFive(7);
}
