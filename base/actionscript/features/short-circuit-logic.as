package demo {
    public class ShortCircuit {
        public static var probeCount:int = 0;

        public static function safeDivides(divisor:int, dividend:int):Boolean {
            return divisor != 0 && (dividend % divisor == 0);
        }

        public static function probeSideEffect():Boolean {
            probeCount++;
            return true;
        }

        public static function main():void {
            trace(safeDivides(0, 10));       // false
            trace(true || probeSideEffect()); // true, probeCount stays 0
        }
    }
}
