string describe(int value) {
    return "int: " + value;
}

string describe(const string &in value) {
    return "text: " + value;
}

string describe(int first, int second) {
    return "pair: " + (first + second);
}

void main() {
    print(describe(7) + "\n");
    print(describe("ok") + "\n");
    print(describe(3, 4) + "\n");
}
