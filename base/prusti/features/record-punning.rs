struct Endpoint {
    host: &'static str,
    port: u16,
}

fn main() {
    let host = "api.local";
    let port = 443;
    let endpoint = Endpoint { host, port };
    let Endpoint { host, port } = endpoint;
    assert_eq!(host, "api.local");
    assert_eq!(port, 443);
}
