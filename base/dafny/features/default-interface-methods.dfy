trait Greeter {
  function Name(): string

  function Welcome(): string {
    "Hello, " + Name()
  }
}

class PlainGreeter extends Greeter {
  const person: string
  constructor(n: string) ensures person == n { person := n; }
  function Name(): string { person }
}

// Dafny trait methods with bodies are inherited directly; abstract methods allow overrides.
trait CustomGreeter {
  function Name(): string
  function Welcome(): string
}

class FormalGreeter extends CustomGreeter {
  const person: string
  constructor(n: string) ensures person == n { person := n; }
  function Name(): string { person }
  function Welcome(): string { "Greetings, Dr. " + Name() }
}

method Main() {
  var plain := new PlainGreeter("Mia");
  var formal := new FormalGreeter("Mia");
  assert plain.Welcome() == "Hello, Mia";
  assert formal.Welcome() == "Greetings, Dr. Mia";
  print plain.Welcome(), " | ", formal.Welcome(), "\n";
}
