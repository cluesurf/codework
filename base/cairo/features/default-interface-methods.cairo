trait Greeter<T> {
    fn name(self: @T) -> ByteArray;
    fn welcome(self: @T) -> ByteArray {
        format!("Hello, {}", Self::name(self))
    }
}

#[derive(Drop)]
struct PlainGreeter { person: ByteArray }

impl PlainGreeterImpl of Greeter<PlainGreeter> {
    fn name(self: @PlainGreeter) -> ByteArray { self.person.clone() }
}

#[derive(Drop)]
struct FormalGreeter { person: ByteArray }

impl FormalGreeterImpl of Greeter<FormalGreeter> {
    fn name(self: @FormalGreeter) -> ByteArray { self.person.clone() }
    fn welcome(self: @FormalGreeter) -> ByteArray {
        let person = self.person.clone();
        format!("Greetings, Dr. {person}")
    }
}

fn main() {
    let plain = PlainGreeter { person: "Mia" };
    let formal = FormalGreeter { person: "Mia" };
    assert_eq!(plain.welcome(), "Hello, Mia");
    assert_eq!(formal.welcome(), "Greetings, Dr. Mia");
}
