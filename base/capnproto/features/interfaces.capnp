@0x86d442aed28cd13d;

interface Greeter {
  greet @0 (name :Text) -> (message :Text);
}

interface FriendlyGreeter extends(Greeter) {
  greetingPrefix @0 () -> (prefix :Text);
}

interface GreetingRunner {
  invoke @0 (greeter :Greeter, name :Text) -> (message :Text);
}

const expectedGreeting :Text = "Hello, Ada!";
