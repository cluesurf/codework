interface Greeter {
  function greet(self, name: string) -> string
}

class FriendlyGreeter {
  prefix: string
}

implements Greeter for FriendlyGreeter {
  function greet(self, name: string) -> string {
    `${self.prefix}, ${name}!`
  }
}

function greetAda<G extends Greeter>(greeter: G) -> string {
  greeter.greet("Ada")
}

function main() -> void {
  let greeter = FriendlyGreeter { prefix: "Hello" };
  log.info(greetAda(greeter));
}
