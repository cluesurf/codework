interface Greeter {
  function greet(name : String) : String
}

class FriendlyGreeter implements Greeter {
  override function greet(name : String) : String {
    return "Hello, ${name}!"
  }
}

var greeter : Greeter = new FriendlyGreeter()
print(greeter.greet("Ada"))
