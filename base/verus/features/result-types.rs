use vstd::prelude::*;

verus! {

pub fn validate_port(port: i32) -> (result: Result<u16, &'static str>)
    ensures
        1 <= port <= 65535 ==> result == Ok::<u16, &'static str>(port as u16),
        !(1 <= port <= 65535) ==> result == Err::<u16, &'static str>("out of range"),
{
    if 1 <= port && port <= 65535 {
        Ok(port as u16)
    } else {
        Err("out of range")
    }
}

} // verus!

pub fn parse_port(text: &str) -> Result<u16, &'static str> {
    let value = text.parse::<i32>().map_err(|_| "invalid port")?;
    validate_port(value)
}

fn main() {
    assert_eq!(parse_port("8080"), Ok(8080));
    assert_eq!(parse_port("0"), Err("out of range"));
    assert_eq!(parse_port("abc"), Err("invalid port"));
}
