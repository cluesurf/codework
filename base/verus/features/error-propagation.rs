use vstd::prelude::*;

verus! {

pub fn check_privileged(port: u16) -> (result: Result<u16, &'static str>)
    ensures
        port < 1024 ==> result == Err::<u16, &'static str>("privileged port"),
        port >= 1024 ==> result == Ok::<u16, &'static str>(port),
{
    if port < 1024 {
        Err("privileged port")
    } else {
        Ok(port)
    }
}

} // verus!

pub fn parse_port(raw: &str) -> Result<u16, &'static str> {
    raw.parse::<u16>().map_err(|_| "invalid port")
}

pub fn open_port(raw: &str) -> Result<u16, &'static str> {
    let port = parse_port(raw)?;
    check_privileged(port)
}

fn main() {
    assert_eq!(open_port("8080"), Ok(8080));
    assert_eq!(open_port("80"), Err("privileged port"));
}
