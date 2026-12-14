package demo {
    public class Sums {
        public static function sumAll(...values):int {
            var total:int = 0;
            for each (var n:int in values) {
                total += n;
            }
            return total;
        }

        public static function main():void {
            trace(sumAll(1, 2, 3, 4)); // 10
        }
    }
}
