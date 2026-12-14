interface Greeter {
  greet(name: str): str;
}

class FriendlyGreeter impl Greeter {
  pub greet(name: str): str {
    return "Hello, {name}!";
  }
}

let greetWith = (greeter: Greeter, name: str): str => {
  return greeter.greet(name);
};

assert(greetWith(new FriendlyGreeter(), "Ada") == "Hello, Ada!");
