fn parse_port(text: &str) -> Result<u16, &'static str> {
    let port: u16 = text.parse().map_err(|_| "invalid port")?;
    if port == 0 {
        return Err("out of range");
    }
    Ok(port)
}

fn main() {
    assert_eq!(parse_port("8080"), Ok(8080));
    assert_eq!(parse_port("0"), Err("out of range"));
    assert_eq!(parse_port("abc"), Err("invalid port"));
}
