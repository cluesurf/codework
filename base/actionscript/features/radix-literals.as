package demo {
    public class Bases {
        public static function allFortyTwo():Boolean {
            var binary:int = parseInt("101010", 2);
            var octal:int = 052;
            var hex:int = 0x2A;
            return binary == 42 && octal == 42 && hex == 42;
        }
    }
}
