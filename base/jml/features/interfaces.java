class Interfaces {
    interface Greeter {
        /*@ public normal_behavior
          @   requires name != null;
          @   ensures \result != null;
          @   pure
          @*/
        String greet(String name);
    }

    static final class FriendlyGreeter implements Greeter {
        @Override
        public String greet(String name) {
            return "Hello, " + name + "!";
        }
    }

    public static void main(String[] args) {
        Greeter greeter = new FriendlyGreeter();
        System.out.println(greeter.greet("Ada"));
    }
}
