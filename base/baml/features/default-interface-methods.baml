interface Greeter {
  function name(self) -> string
  function welcome(self) -> string { `Hello, ${self.name()}` }
}

class PlainGreeter { person: string }
implements Greeter for PlainGreeter {
  function name(self) -> string { self.person }
}

class FormalGreeter { person: string }
implements Greeter for FormalGreeter {
  function name(self) -> string { self.person }
  function welcome(self) -> string { `Greetings, Dr. ${self.name()}` }
}

function main() -> void {
  let plain = PlainGreeter { person: "Mia" };
  let formal = FormalGreeter { person: "Mia" };
  log.info(plain.welcome());
  log.info(formal.welcome());
}
