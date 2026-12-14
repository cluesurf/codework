class Main {
    static function main() {
        final maskA = 0b1100;
        final maskB = 0b1010;
        final andMask = maskA & maskB;
        final orMask = maskA | maskB;
        final xorMask = maskA ^ maskB;
        final notMask = (~maskA) & 0b1111;
        trace('and=$andMask or=$orMask xor=$xorMask not=$notMask');
    }
}
