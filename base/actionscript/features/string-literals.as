package demo {
    public class Text {
        public static function checkGreeting():Boolean {
            var greeting:String = "Hello, \"world\"\n";
            return greeting.charAt(greeting.length - 1) == "\n";
        }
    }
}
