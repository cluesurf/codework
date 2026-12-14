fn parse_port(text: &str) -> Result<u16, String> {
    let port: u16 = text.parse().map_err(|_| String::from("invalid integer"))?;
    if port == 0 {
        return Err(String::from("port out of range"));
    }
    Ok(port)
}

fn main() {
    assert_eq!(parse_port("8080"), Ok(8080));
    assert!(parse_port("0").is_err());
    assert!(parse_port("abc").is_err());
}
