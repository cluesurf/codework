package demo {
    public class Greeting {
        public static function greet(name:String, punctuation:String = "!"):String {
            return "Hello, " + name + punctuation;
        }

        public static function main():void {
            trace(greet("Ada"));      // Hello, Ada!
            trace(greet("Ada", "?")); // Hello, Ada?
        }
    }
}
