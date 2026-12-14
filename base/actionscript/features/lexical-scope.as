package demo {
    public class Lexical {
        private static var base:int = 10;

        public static function addBase(x:int):int {
            return x + base;
        }

        public static function run():int {
            var base:int = 100;
            return addBase(5); // 15
        }
    }
}
