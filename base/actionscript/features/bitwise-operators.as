package demo {
    public class Masks {
        public static function main():void {
            var maskA:int = 0xC;          // 0b1100
            var maskB:int = 0xA;          // 0b1010
            var andBits:int = maskA & maskB;   // 8
            var orBits:int  = maskA | maskB;   // 14
            var xorBits:int = maskA ^ maskB;   // 6
            var notBits:int = (~maskA) & 0xF;  // 3
            trace(andBits, orBits, xorBits, notBits);
        }
    }
}
