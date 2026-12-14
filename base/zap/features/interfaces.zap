pub protocol Greeter {
  fn greet(self, name :: String) -> String
}

pub struct FriendlyGreeter {}

impl Greeter, for: FriendlyGreeter {
  pub fn greet(_self :: FriendlyGreeter, name :: String) -> String {
    "Hello, #{name}!"
  }
}

pub struct App {
  pub fn welcome(greeter :: Greeter) -> String {
    Greeter.greet(greeter, "Ada")
  }
}
