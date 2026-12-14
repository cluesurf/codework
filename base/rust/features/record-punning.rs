struct Endpoint {
    host: &'static str,
    port: u16,
}

fn main() {
    let host = "api.local";
    let port = 443;
    let endpoint = Endpoint { host, port };
    let Endpoint { host, port } = endpoint;
    println!("{host}:{port}");
}
