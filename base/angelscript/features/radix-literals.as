void main() {
    int binVal = 0b101010;
    int octVal = 0o52;
    int hexVal = 0x2A;
    bool equal = (binVal == 42) && (octVal == 42) && (hexVal == 42);
    print(binVal + " " + octVal + " " + hexVal + " equal=" + equal + "\n");
}
