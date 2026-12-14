package demo {
    public class Digits {
        public static function countDigits(n:int):int {
            var count:int = 0;
            do {
                n = int(n / 10);
                count++;
            } while (n != 0);
            return count;
        }
    }
}
