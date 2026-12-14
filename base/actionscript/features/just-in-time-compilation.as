package demo {
    public class HotLoop {
        // AVM2 NanoJIT compiles this hot ABC bytecode loop to native machine code.
        public static function sumStep(n:int):Number {
            var total:Number = 0;
            for (var i:int = 1; i <= n; i++) {
                total += i;
            }
            return total;
        }

        public static function main():void {
            trace(sumStep(100000)); // 5000050000
        }
    }
}
