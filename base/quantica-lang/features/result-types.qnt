fn parse_port(text: string) -> Result<int, string> {
    let parsed = parse_int(text);
    if !parsed.is_ok() {
        return Err("invalid port");
    }
    let port = parsed.unwrap();
    if port < 1 || port > 65535 {
        return Err("out of range");
    }
    return Ok(port);
}

fn main() {
    print(parse_port("8080"));
    print(parse_port("0"));
    print(parse_port("abc"));
}
