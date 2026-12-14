void main() {
    int left = 3 << 2;
    int arithRight = -16 >> 2;
    uint logicRight = uint(-16) >>> 2;
    print(left + " " + arithRight + " " + logicRight + "\n");
}
