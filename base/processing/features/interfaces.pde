interface Greeter {
  String greet(String name);
}

class FriendlyGreeter implements Greeter {
  public String greet(String name) {
    return "Hello, " + name + "!";
  }
}

void setup() {
  Greeter greeter = new FriendlyGreeter();
  println(greeter.greet("Ada"));
  exit();
}
