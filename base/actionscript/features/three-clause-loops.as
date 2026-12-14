package demo {
    public class Powers {
        public static function sumPowersOfTwo():int {
            var sum:int = 0;
            for (var x:int = 1; x < 100; x *= 2) {
                sum += x;
            }
            return sum; // 127
        }
    }
}
