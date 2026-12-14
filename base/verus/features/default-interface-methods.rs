use vstd::prelude::*;

verus! {

pub trait GreetSpec {
    spec fn name_spec(&self) -> Seq<char>;

    fn name(&self) -> (n: &'static str)
        ensures
            n@ == self.name_spec();
}

} // verus!

pub trait Greeter {
    fn name(&self) -> &str;

    fn welcome(&self) -> String {
        format!("Hello, {}", self.name())
    }
}

pub struct PlainGreeter(pub &'static str);
pub struct FormalGreeter(pub &'static str);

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
}
