package demo {
    public class Pipeline {
        public static function addOne(x:int):int { return x + 1; }
        public static function square(x:int):int { return x * x; }

        public static function run():int {
            var ops:Array = [addOne, square];
            var value:int = 3;
            for each (var fn:Function in ops) {
                value = fn(value);
            }
            return value; // 16
        }
    }
}
