trait Greeter {
    fn name(&self) -> &str;
    fn welcome(&self) -> String {
        format!("Hello, {}", self.name())
    }
}

struct PlainGreeter(&'static str);
struct FormalGreeter(&'static str);

impl Greeter for PlainGreeter {
    fn name(&self) -> &str { self.0 }
}

impl Greeter for FormalGreeter {
    fn name(&self) -> &str { self.0 }
    fn welcome(&self) -> String {
        format!("Greetings, Dr. {}", self.name())
    }
}

fn main() {
    assert_eq!(PlainGreeter("Mia").welcome(), "Hello, Mia");
    assert_eq!(FormalGreeter("Mia").welcome(), "Greetings, Dr. Mia");
    println!("{} | {}", PlainGreeter("Mia").welcome(), FormalGreeter("Mia").welcome());
}
