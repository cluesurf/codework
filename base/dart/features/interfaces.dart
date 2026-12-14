abstract interface class Greeter {
  String greet(String name);
}

class FriendlyGreeter implements Greeter {
  @override
  String greet(String name) => 'Hello, $name!';
}

void main() {
  final Greeter greeter = FriendlyGreeter();
  print(greeter.greet('Ada'));
}
