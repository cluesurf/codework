struct Endpoint {
    host: u8[:],
    port: i32,
}

fn formatEndpoint(endpoint: Endpoint) {
    let Endpoint { host, port } = endpoint;
    print(host, ":", port); // api.local:443
}

fn main() {
    let host = "api.local";
    let port = 443;
    let endpoint = Endpoint { host, port };
    formatEndpoint(endpoint);
}
