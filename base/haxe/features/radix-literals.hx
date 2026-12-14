class Main {
    static function parseRadix(digits:String, base:Int):Int {
        var total = 0;
        for (index in 0...digits.length) {
            total = total * base + (StringTools.fastCodeAt(digits, index) - "0".code);
        }
        return total;
    }

    static function main() {
        // Haxe supports decimal, hexadecimal (0x), and binary (0b, Haxe 4.3+) literals.
        final binaryValue = 0b101010;
        final octalValue = parseRadix("52", 8);
        final hexValue = 0x2A;
        trace(binaryValue == 42 && octalValue == 42 && hexValue == 42);
    }
}
