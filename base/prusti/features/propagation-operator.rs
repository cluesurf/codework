fn parse_port(raw: &str) -> Result<u16, &'static str> {
    raw.parse::<u16>().map_err(|_| "invalid port")
}

fn sum_ports(first: &str, second: &str) -> Result<u16, &'static str> {
    let left = parse_port(first)?;
    let right = parse_port(second)?;
    Ok(left + right)
}

fn main() {
    assert_eq!(sum_ports("8000", "80"), Ok(8080));
    assert_eq!(sum_ports("bad", "80"), Err("invalid port"));
}
