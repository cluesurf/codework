package demo {
    public interface Greeter {
        function greet(name:String):String;
    }

    public class FriendlyGreeter implements Greeter {
        public function greet(name:String):String {
            return "Hello, " + name + "!";
        }
    }
}
