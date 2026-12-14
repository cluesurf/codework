use std::fmt;

fn parse_port(raw: str) -> Result<int, str> {
    let port = fmt::parse_int(raw)?;
    if port >= 1 && port <= 65535 { return Ok(port); }
    return Err("port out of range");
}

fn check_privileged(port: int) -> Result<int, str> {
    if port < 1024 { return Err("privileged port"); }
    return Ok(port);
}

fn validate_port(raw: str) -> Result<int, str> {
    let port = parse_port(raw)?;
    return check_privileged(port);
}
