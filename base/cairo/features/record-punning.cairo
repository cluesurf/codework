#[derive(Drop)]
struct Endpoint {
    host: ByteArray,
    port: u16,
}

fn main() {
    let host: ByteArray = "api.local";
    let port: u16 = 443;

    let endpoint = Endpoint { host, port };
    let Endpoint { host, port } = endpoint;

    assert_eq!(host, "api.local");
    assert_eq!(port, 443);
}
