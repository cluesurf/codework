use vstd::prelude::*;

verus! {

pub struct Endpoint {
    pub host: &'static str,
    pub port: u16,
}

pub fn roundtrip_endpoint() -> (result: (&'static str, u16))
    ensures
        result == ("api.local", 443u16),
{
    let host = "api.local";
    let port: u16 = 443;
    let endpoint = Endpoint { host, port };
    let Endpoint { host, port } = endpoint;
    (host, port)
}

} // verus!

fn main() {
    assert_eq!(roundtrip_endpoint(), ("api.local", 443));
}
