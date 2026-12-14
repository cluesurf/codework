public class GreetingService {
    public interface Greeter {
        String greet(String name);
    }

    public class FriendlyGreeter implements Greeter {
        public String greet(String name) {
            return 'Hello, ' + name + '!';
        }
    }

    public static String run() {
        Greeter greeter = new FriendlyGreeter();
        return greeter.greet('Ada');
    }
}
