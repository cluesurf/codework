library "interfaces";
import Cpp library "<string>";

interface Greeter {
  fn Greet[self: Self](name: Cpp.std.string) -> Cpp.std.string;
}

class FriendlyGreeter {
  impl as Greeter {
    fn Greet[self: Self](name: Cpp.std.string) -> Cpp.std.string {
      return Cpp.std.string("Hello, ") + name + "!";
    }
  }
}

fn Welcome[G:! Greeter](greeter: G, name: Cpp.std.string) -> Cpp.std.string {
  return greeter.Greet(name);
}

fn VerifyInterface() -> Cpp.std.string {
  let greeter: FriendlyGreeter = {};
  return Welcome(greeter, Cpp.std.string("Ada"));
}
