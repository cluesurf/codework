fn parse_port(raw: &str) -> Result<u16, &'static str> {
    raw.parse::<u16>().map_err(|_| "invalid port")
}

fn sum_ports(a: &str, b: &str) -> Result<u16, &'static str> {
    Ok(parse_port(a)? + parse_port(b)?)
}

fn main() {
    println!("{:?} {:?}", sum_ports("8000", "80"), sum_ports("bad", "80"));
}
