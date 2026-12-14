fn parse_port(text: &str) -> Result<u16, &'static str> {
    let port: i32 = text.parse().map_err(|_| "invalid port")?;
    if (1..=65535).contains(&port) {
        Ok(port as u16)
    } else {
        Err("out of range")
    }
}

fn main() {
    for raw in ["8080", "0", "abc"] {
        println!("{raw} -> {:?}", parse_port(raw));
    }
}
