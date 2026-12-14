trait Greeter {
    fn name(self) -> str<3>;

    fn welcome(self) -> [u8] {
        let mut output = "Hello, ".as_bytes().as_slice();
        for byte in self.name().as_bytes() { output = output.push_back(byte); }
        output
    }
}

struct PlainGreeter { person: str<3> }
struct FormalGreeter { person: str<3> }

impl Greeter for PlainGreeter {
    fn name(self) -> str<3> { self.person }
}

impl Greeter for FormalGreeter {
    fn name(self) -> str<3> { self.person }
    fn welcome(self) -> [u8] {
        let mut output = "Greetings, Dr. ".as_bytes().as_slice();
        for byte in self.name().as_bytes() { output = output.push_back(byte); }
        output
    }
}

#[test]
fn test_default_interface_methods() {
    assert_eq(PlainGreeter { person: "Mia" }.welcome(), "Hello, Mia".as_bytes().as_slice());
    assert_eq(FormalGreeter { person: "Mia" }.welcome(), "Greetings, Dr. Mia".as_bytes().as_slice());
}
