package demo {
    public class Parser {
        public static function parsePositive(text:String):int {
            var value:int = parseInt(text, 10);
            if (isNaN(value) || value <= 0) {
                throw new ArgumentError("must be positive");
            }
            return value;
        }

        public static function parseOrZero(text:String):int {
            try {
                return parsePositive(text);
            } catch (err:ArgumentError) {
                return 0;
            }
        }
    }
}
