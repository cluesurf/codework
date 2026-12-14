trait Greeter {
    fn name(&self) -> &str;

    fn welcome(&self) -> String {
        format!("Hello, {}", self.name())
    }
}

struct PlainGreeter(&'static str);
impl Greeter for PlainGreeter {
    fn name(&self) -> &str { self.0 }
}

struct FormalGreeter(&'static str);
impl Greeter for FormalGreeter {
    fn name(&self) -> &str { self.0 }
    fn welcome(&self) -> String {
        format!("Greetings, Dr. {}", self.name())
    }
}

#[kani::proof]
fn verify_default_interface_methods() {
    assert_eq!(PlainGreeter("Mia").welcome(), "Hello, Mia");
    assert_eq!(FormalGreeter("Mia").welcome(), "Greetings, Dr. Mia");
}
