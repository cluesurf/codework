struct ConnectOptions<'a> {
    host: &'a str,
    port: u16,
    tls: bool,
}

fn connect(opts: ConnectOptions<'_>) -> String {
    let scheme = if opts.tls { "https" } else { "http" };
    format!("{scheme}://{}:{}", opts.host, opts.port)
}

fn main() {
    let url = connect(ConnectOptions { tls: true, port: 443, host: "example.com" });
    println!("{url}");
}
