package demo {
    public class Positives {
        public static function sumPositives():int {
            var items:Array = [3, -1, 4, -2, 5];
            var sum:int = 0;
            for each (var item:int in items) {
                if (item < 0) {
                    continue;
                }
                sum += item;
            }
            return sum; // 12
        }
    }
}
