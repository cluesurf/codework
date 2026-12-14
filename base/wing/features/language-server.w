// Served by `wing lsp` for hover signatures and go-to-definition.
pub class Greeter {
  pub static greet(name: str): str {
    return "Hello, {name}!";
  }
}

let message = Greeter.greet("Ada");
assert(message == "Hello, Ada!");
