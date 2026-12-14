fn parse_port(raw: &str) -> Result<u16, &'static str> {
    raw.parse::<u16>().map_err(|_| "invalid port")
}

fn check_privileged(port: u16) -> Result<u16, &'static str> {
    if port < 1024 {
        Err("privileged port")
    } else {
        Ok(port)
    }
}

fn open_port(raw: &str) -> Result<u16, &'static str> {
    let port = parse_port(raw)?;
    check_privileged(port)
}

fn main() {
    assert_eq!(open_port("8080"), Ok(8080));
    assert_eq!(open_port("80"), Err("privileged port"));
}
