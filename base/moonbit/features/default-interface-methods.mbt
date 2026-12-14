trait Greeter {
  name(Self) -> String
  welcome(Self) -> String = _
}

impl Greeter with welcome(self) {
  "Hello, " + self.name()
}

struct PlainGreeter(String)
struct FormalGreeter(String)

impl Greeter for PlainGreeter with name(self) { self.0 }
impl Greeter for FormalGreeter with name(self) { self.0 }
impl Greeter for FormalGreeter with welcome(self) {
  "Greetings, Dr. " + self.name()
}

fn main {
  println(PlainGreeter("Mia").welcome())
  println(FormalGreeter("Mia").welcome())
}
