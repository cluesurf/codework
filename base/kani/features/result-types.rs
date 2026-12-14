fn parse_port(text: &str) -> Result<u16, &'static str> {
    match text.parse::<u16>() {
        Ok(port) if port >= 1 => Ok(port),
        Ok(_) => Err("out of range"),
        Err(_) => Err("invalid port"),
    }
}

#[kani::proof]
fn verify_result_types() {
    assert_eq!(parse_port("8080"), Ok(8080));
    assert_eq!(parse_port("0"), Err("out of range"));
    assert_eq!(parse_port("abc"), Err("invalid port"));
}
