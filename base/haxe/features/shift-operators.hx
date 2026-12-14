class Main {
    static function main() {
        final leftShifted = 3 << 2;
        final arithRight = -16 >> 2;
        final logicalRight = -16 >>> 2;
        trace('left=$leftShifted arith=$arithRight logical=$logicalRight');
    }
}
